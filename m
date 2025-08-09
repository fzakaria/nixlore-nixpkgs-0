From: "Majitelll" <Majitelll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] labymod-launcher 2.1.10 to 2.1.12
Date: Sat, 09 Aug 2025 20:20:00 +0000
Message-ID: <432341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432341
X-GitHub-Login: Majitelll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated labymod-launcher to latest version 2.1.12. 
Patch notes include:
- Fixed player renderer within textures library
- Fixed blocking port 25565 in some cases
- Improved news un/read state

I have built the package and verified basic binary functionality.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/432341
base-commit: 9e8f2d50a314aca3e70b52b8387de2a18d080b19
