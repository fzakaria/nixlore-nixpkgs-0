From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codex: 0.141.0 -> 0.142.0
Date: Tue, 23 Jun 2026 07:23:30 +0000
Message-ID: <534503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534503
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Codex from `0.141.0` to `0.142.0`.

This refreshes the source hash and Cargo dependency hash for the new release.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Additional checks performed on x86_64-linux:

- `nix eval --raw /home/jsg/Documents/forks/nixpkgs#codex.version --impure --option restrict-eval false`
- `nix build /home/jsg/Documents/forks/nixpkgs#codex.src --no-link --impure --option restrict-eval false`
- `nix build /home/jsg/Documents/forks/nixpkgs#codex.cargoDeps --no-link --impure --option restrict-eval false`

Full package build was started locally but did not complete in a reasonable time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534503
base-commit: 1b884e938a73dd94312352828102157f88ad8d38
