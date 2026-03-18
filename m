From: "Majitelll" <Majitelll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] _010editor: 16.0.3 -> 16.0.4
Date: Wed, 18 Mar 2026 14:14:22 +0000
Message-ID: <501032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501032
X-GitHub-Login: Majitelll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Version bump: 16.0.3 -> 16.0.4
- Switch from `desktopItem` to `desktopItems` with `copyDesktopItems` (nixpkgs idiom)
- Updated source hashes
- Simplified platform conditional

## Changelog (from upstream)
- Fixed after a Replace all operation, sometimes bytes at the end of the file were not drawn properly until another edit was made.
- Fixed opening a file from Windows Explorer when 010 Editor was minimized did not properly restore the application.
- Fixed in the Run on File drop-down, a template can now be run on a duplicate view of a file.
- Fixed on Linux, the Shift_JIS character set could crash on some files (switched from icu to iconv).
- Fixed Goto Address now works with numbers in the Template Results in Decimal/Hex notation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501032
base-commit: c9fdda7d5ac310dc362cf8e52593faaf4574f9d1
