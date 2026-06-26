From: "mvonbuelow" <mvonbuelow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnuplot: enable bitmap terminals
Date: Fri, 26 Jun 2026 08:02:01 +0000
Message-ID: <535537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535537
X-GitHub-Login: mvonbuelow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable gnuplot bitmap terminals by passing `--with-bitmap-terminals` to configure.

This is a duplicate of https://github.com/NixOS/nixpkgs/pull/533595, as I accidentally broke the branch history due to using a shallow clone.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/535537
base-commit: cfd248010d65426a7af2a11ca1481bc7741a15ed
