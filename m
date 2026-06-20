From: "mvonbuelow" <mvonbuelow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnuplot: enable bitmap terminals
Date: Sat, 20 Jun 2026 12:08:57 +0000
Message-ID: <533595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533595
X-GitHub-Login: mvonbuelow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnuplot: enable bitmap terminals

Enable gnuplot bitmap terminals by passing `--with-bitmap-terminals` to configure.

This enables legacy bitmap-based terminal drivers (e.g. pbm, epson, hpljii, hp500c) without introducing additional dependencies.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`:
    - `gnuplot -e "set term"` shows additional bitmap terminals

- [ ] [Nixpkgs tests] in [nixos/tests].
- [ ] [Package tests] at `passthru.tests`.
- [x] Ran `nixpkgs-review` on this PR.
- [ ] NixOS Release Notes / Package update (not applicable)
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs
- [x] Follows the automation/AI policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533595
base-commit: e4033895e6bbdd263f5f41536cd8a7618f99fbfd
