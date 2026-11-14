From: "zzantares" <zzantares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sentence-transformers: fixed by excluding test for all platforms
Date: Sat, 14 Nov 2026 15:05:04 +0000
Message-ID: <588221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588221
X-GitHub-Login: zzantares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test was only excluded for aarch64-linux but it's also needed in
x86_64-linux and darwin as well it seems, so moved it out of the unconditional
excluded tests.

Made as part of #ZurichZHF. 

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/588221
base-commit: 9624d0cda7a818ec5828a17be6e2c2a5928526d9
