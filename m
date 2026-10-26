From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dnsight: add missing CLI dependency
Date: Mon, 26 Oct 2026 10:48:29 +0000
Message-ID: <579174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579174
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the CLI is not usable:
```shellsession
$ nix --experimental-features 'nix-command flakes' run github:NixOS/nixpkgs/ea95a11116cbf8fc0e24e769e80988a902ca60f2#dnsight
Traceback (most recent call last):
  File "/nix/store/bb0dln9kkghhpg0w96lkwfs31bid1mkk-python3.14-dnsight-1.0.2/bin/.dnsight-wrapped", line 6, in <module>
    from dnsight.cli import app
  File "/nix/store/bb0dln9kkghhpg0w96lkwfs31bid1mkk-python3.14-dnsight-1.0.2/lib/python3.14/site-packages/dnsight/cli/__init__.py", line 5, in <module>
    from dnsight.cli.main import app
  File "/nix/store/bb0dln9kkghhpg0w96lkwfs31bid1mkk-python3.14-dnsight-1.0.2/lib/python3.14/site-packages/dnsight/cli/main.py", line 9, in <module>
    import click.exceptions
ModuleNotFoundError: No module named 'click'
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579174`
Commit: `ca2d13c7b7394bde3a406543338a2228e4f06939`

---
### `x86_64-linux`

  ✅ 3 packages built:

- dnsight
- python314Packages.dnsight
- python313Packages.dnsight

---
### `aarch64-linux`

  ✅ 3 packages built:

- dnsight
- python314Packages.dnsight
- python313Packages.dnsight

---
### `aarch64-darwin`

  ✅ 3 packages built:

- dnsight
- python314Packages.dnsight
- python313Packages.dnsight

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579174
base-commit: 6f665e81f0806da091748201d96abdfb1daf1421
