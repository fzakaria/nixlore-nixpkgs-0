From: "piyush-1337" <piyush-1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] clice: init at 1.0.0
Date: Mon, 16 Nov 2026 15:55:07 +0000
Message-ID: <589075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589075
X-GitHub-Login: piyush-1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [clice](https://github.com/clice-io/clice) at 1.0.0, a C/C++ language server.

Packaged using upstream prebuilt release binaries.

Resolves #371320

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589075
base-commit: 856327e3107a39d55d284915b9212e997876a638
