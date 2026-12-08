require "test_helper"

class LicenseTest < ActiveSupport::TestCase
  test "license copyright notice contains the current year" do
    year = Date.current.year
    expected_line = "Copyright (c) #{year} University of Maryland"
    license_lines = Rails.root.join("LICENSE.md").read.lines.map(&:chomp)

    assert_includes license_lines, expected_line,
                    "Update LICENSE.md to include: #{expected_line}"
  end
end
