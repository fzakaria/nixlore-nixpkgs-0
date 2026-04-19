From: "0xCCF4" <0xCCF4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] photo-sort: init at 0.3.2
Date: Sun, 19 Apr 2026 16:33:54 +0000
Message-ID: <511488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511488
X-GitHub-Login: 0xCCF4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PhotoSort is a robust command-line tool written in Rust that streamlines the organization of photo/video collections.

PhotoSort solves the problem of having pictures/videos from different cameras and devices that use different naming conventions to name created files. When viewing photos/videos in a file browser, this can be confusing because they are not sorted by date. PhotoSort solves this problem by renaming images/videos based on their EXIF metadata or file names, unifying the naming convention and making it easy to browse photos/videos by date.

## Things done

1. Added myself to the maintainers list.
2. Added the package `photo_sort` (<https://github.com/0xCCF4/PhotoSort/>)

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## Checklist adding new package
- [x] Is the package ready for general use? -> Yes
- [x] Does the project have a clear license statement? -> Yes
- [x] How realistic is it that it will be used by other people? -> It is being used by others
- [x] Is the software actively maintained upstream? -> Yes
- [x] Are you willing to maintain the package? -> Yes
- [x] Is the app security critical -> No

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511488
base-commit: cbd5a8b25b12ef2b7840a7f65640f05573407bd6
