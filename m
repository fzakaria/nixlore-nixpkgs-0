From: "Panakotta00" <Panakotta00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] magicq: init at 1.9.7.3
Date: Mon, 12 Jan 2026 01:31:00 +0000
Message-ID: <479203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479203
X-GitHub-Login: Panakotta00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description
Adds MagicQ by ChamSys Ltd. to nixpkgs.

Repackages the from the developer provided .deb file.

MagicQ Homepage: https://chamsyslighting.com/product/magicq-software/

The licensing scheme is unclear but probably full copyright by ChamSys Ltd. and all rights reserved for ChamSys Ltd.

I'm unsure about the Qt5 setup. I don't know how to fix the Qt Platform Plugin issue. I only got it working using a wrapper that configures the necessary environment variables.

The wrapper also specifies a certain working directory. This is required by MagicQ to function properly.
I have also manually overwritten a .desktop file as the in the .deb file provided ones appear to not work properly (tested with ulauncher).

I'm also unsure about any ChamSys specific drivers, I've used and tested it as pure PC application (on laptop using touchscreen) and with Art-Net output.

# Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479203
base-commit: e76049af8d47ae26ad53d1068d1caa5f8ab2cf79
