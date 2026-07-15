From: "jrwdexter" <jrwdexter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clickup: 3.5.185 -> 3.5.230
Date: Wed, 15 Jul 2026 18:40:18 +0000
Message-ID: <542323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542323
X-GitHub-Login: jrwdexter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATED PR COMMENT (original removed for policy violations):

Updates `clickup` from 3.5.185 to 3.5.230.

Change: Upstream 3.5.230 removed `--no-sandbox` from the `.desktop` `Exec` line.

Validation: ran `NIXPKGS_ALLOW_UNFREE=1 nix-build -A clickup --impure` and validated clickup works on 3.5.230 as intended.

## Disclosure

Claude Code (Claude Opus 4.8) assisted with this change. I reviewed it
and am accountable for it. The commit carries an `Assisted-by:` trailer
per CONTRIBUTING.md.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Tested via `nix-build -A clickup` and launched the resulting binary
- [x] Ran the package's `passthru.updateScript`
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

cc @heisfer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542323
base-commit: 95bde44920681c8854c2327e6cd2972d53382ff3
