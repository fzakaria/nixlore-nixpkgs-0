From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] various: add booxter as maintainer
Date: Sat, 24 Oct 2026 05:56:25 +0000
Message-ID: <578179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578179
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages are from https://github.com/NixOS/nixpkgs/issues/576945, others are already orphaned. I use them on my machines and would like to help maintaining.

- **prometheus-nut-exporter: add booxter as maintainer**
- **python3Packages.fastapi: add booxter as maintainer**
- **python3Packages.pydantic: add booxter as maintainer**
- **python3Packages.starlette: add booxter as maintainer**
- **python3Packages.uvicorn: add booxter as maintainer**
- **iftop: add booxter as maintainer**
- **lsof: add booxter as maintainer**
- **pstree: add booxter as maintainer**
- **dhcpcd: add booxter as maintainer**
- **radeontop: add booxter as maintainer**
- **bridge-utils: add booxter as maintainer**
- **git-pw: add booxter as maintainer**
- **defaultbrowser: add booxter as maintainer**
- **xdpyinfo: add booxter as maintainer**
- **xquartz: add booxter as maintainer**
- **xterm: add booxter as maintainer**
- **xwininfo: add booxter as maintainer**
- **hdparm: add booxter as maintainer**
- **snapper: add booxter as maintainer**

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578179
base-commit: eb5a4245a565f1fdee46042a53b64bee33fc5898
