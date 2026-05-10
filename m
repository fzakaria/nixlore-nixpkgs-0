From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] clippy-copy: init at 1.6.9
Date: Sun, 10 May 2026 19:32:48 +0000
Message-ID: <518816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518816
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on #456824

[Clippy](https://github.com/neilberkman/clippy) allows easily copy/pasting files and text on macos (more extensive than native pbcopy). I use it mainly to copy files from yazi into the browser, gimp, etc.

I've used clippy for a long time through nix-darwin and finally came around packaging it. The references PR does the same but the author seems a little busy so I'm suggesting this.

`doCheck = false` is set because clipboard related tests fail in the sandbox during build.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518816
base-commit: 27198194e52129ccd8e845e7d5911911e7fea7d7
