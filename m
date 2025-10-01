From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] electron-mail: 5.3.0 -> 5.3.3
Date: Wed, 01 Oct 2025 21:00:48 +0000
Message-ID: <447830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447830
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `electron-mail` to the upstream v5.3.3 release (latest AppImage).

- use `--replace-fail` so the desktop entry patch fails if upstream changes
- fix the meta description typo

Upstream release notes: https://github.com/vladimiry/ElectronMail/releases/tag/v5.3.3

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in `nixos/tests`
  - [ ] Package tests (`passthru.tests`)
  - [ ] Tests in `lib/tests` or `pkgs/test`
- [x] Ran `nixpkgs-review` on this PR (optional)
- [ ] Tested basic functionality of all binary files
- Nixpkgs Release Notes
  - [ ] Package update (major/breaking)
- NixOS Release Notes
  - [ ] Module addition
  - [ ] Module update
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md`

Tested via `nix build .#electron-mail` on x86_64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447830
base-commit: db3920c68469b957600061cc6866fa616e13ccbf
