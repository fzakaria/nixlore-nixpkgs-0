From: "EtienneLescot" <EtienneLescot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openscreen: 1.4.0 -> 2.2.2
Date: Sat, 14 Nov 2026 15:11:55 +0000
Message-ID: <588228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588228
X-GitHub-Login: EtienneLescot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved from siddharthvaddem/openscreen to https://github.com/getopenscreen/openscreen. I maintain both the app and this package.

- Source, homepage and changelog now point to getopenscreen.
- 2.x needs three native parts, packaged as sibling files like in the upstream flake: the compositor addon (Rust, against an LGPL ffmpeg with openh264), the PipeWire capture helper and the whisper.cpp server for captions.
- electron_41 is EOL, so this uses electron_43.
- Linux only for now: the macOS native parts are not packaged yet.

Supersedes #556241. Thanks to @vorburger for raising the move in #572221 and getopenscreen/openscreen#1083.

Changelog: https://github.com/getopenscreen/openscreen/releases/tag/v2.2.2

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588228
base-commit: 0708268b4f8d6f131727f49103896a132ac350c2
