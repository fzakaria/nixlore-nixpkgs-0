From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maak: init at 0.12.0
Date: Thu, 22 Oct 2026 13:01:48 +0000
Message-ID: <577365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577365
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds [maak](https://codeberg.org/jjba23/maak), a command runner à la Make written in Guile Scheme, at version 0.12.0.

- New package under `pkgs/by-name/ma/maak`
- Installs the CLI, the byte-compiled Guile library, bash/fish/zsh completions and the manual page
- The launcher is wrapped with the Guile interpreter and the core utilities it shells out to (`coreutils`, `util-linux`, `bash`)
- `gitUpdater` enabled

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (not applicable)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

`nix-build -A maak` succeeds, the `installCheck` phase runs `maak --version` and reports `0.12.0`, and `./ci/nixpkgs-vet.sh master` passes.

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

Co-Authored-By: eca-agent <git@eca.dev>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577365
base-commit: e71c01254600b4e737cf862173dbfd4ffd3d9fc9
