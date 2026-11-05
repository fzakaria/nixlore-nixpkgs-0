From: "ZaferOrucoglu" <ZaferOrucoglu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.tuxedo-drivers: install hwdb and modprobe rules
Date: Thu, 05 Nov 2026 12:01:15 +0000
Message-ID: <583595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583595
X-GitHub-Login: ZaferOrucoglu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #577948.

Install upstream `hwdb.d` and `modprobe.d` configuration files introduced in 4.25.0:
- `hwdb.d`: Provides keyboard mappings and sensor rules for Tuxedo hardware.
- `modprobe.d`: Blacklists conflicting upstream modules.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583595
base-commit: 09a4813921f0900aae5c45cb4ef0f8b5175f215e
