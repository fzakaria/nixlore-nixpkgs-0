From: "KeksNino" <KeksNino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] equibop: 3.2.2 -> 3.3.4
Date: Mon, 16 Nov 2026 16:46:40 +0000
Message-ID: <589090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589090
X-GitHub-Login: KeksNino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update equibop to v3.3.4
- bump electron version from 43 to 45
- remove compilearrpc step from bun as i believe its not necessary anymore (mts file got removed)

Changelogs: https://github.com/Equicord/Equibop/releases

## Things done
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589090
base-commit: 5c38e25e3ce45ab7a7c905d57d07ef1ea4330366
