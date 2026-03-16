From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python3Packages.supabase: 2.28.0 -> 2.28.3
Date: Mon, 16 Mar 2026 15:01:22 +0000
Message-ID: <500418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500418
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the Supabase Python client stack to **v2.28.3** (original pr was for v2.28.2)

Changelog:
- https://github.com/supabase/supabase-py/blob/v2.28.3/CHANGELOG.md
- https://github.com/supabase/supabase-py/releases/tag/v2.28.3

closes https://github.com/NixOS/nixpkgs/pull/499998

## Things done

- Built on platform:
  - [x] x86_64-linux (NixOS)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

  Commands run:
  - `nix build -L .#python3Packages.postgrest`
  - `nix build -L .#python3Packages.supabase`
  - `nix build -L .#python3Packages.realtime`
  - `nix build -L .#python3Packages.storage3`
  - `nix build -L .#python3Packages.supabase-auth`
  - `nix build -L .#python3Packages.supabase-functions`

- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500418
base-commit: 8e781aae8c8d080d85ad144b42390894a8a1f8a2
