From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] greed: 4.3 -> 4.5
Date: Fri, 03 Apr 2026 18:29:40 +0000
Message-ID: <506363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506363
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build was failing
```
$ hydra-check --arch=aarch64-linux greed
Build Status for nixpkgs.greed.aarch64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.greed.aarch64-linux
✖ (Failed)  greed-4.3  2026-03-21  https://hydra.nixos.org/build/324224966
✖ (Failed)  greed-4.3  2026-03-16  https://hydra.nixos.org/build/322117334
✖ (Failed)  greed-4.3  2026-02-13  https://hydra.nixos.org/build/319716094
✖ (Failed)  greed-4.3  2026-01-07  https://hydra.nixos.org/build/317841611
✔           greed-4.3  2025-11-24  https://hydra.nixos.org/build/314586160
✔           greed-4.3  2025-11-23  https://hydra.nixos.org/build/314168693
✔           greed-4.3  2025-11-13  https://hydra.nixos.org/build/313152818
✔           greed-4.3  2025-10-21  https://hydra.nixos.org/build/310381633
✔           greed-4.3  2025-10-06  https://hydra.nixos.org/build/308821157
✔           greed-4.3  2025-09-11  https://hydra.nixos.org/build/306899135
```
Updating to 4.5 seems to have fixed the issue.

https://gitlab.com/esr/greed/-/compare/4.3...4.5?from_project_id=312498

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506363
base-commit: 1360f6eb78c4183924c5644b284ba7e98d3f9b79
