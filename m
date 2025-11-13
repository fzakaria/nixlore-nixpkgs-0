From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lima: 1.2.2 -> 2.0.3
Date: Thu, 13 Nov 2025 08:29:55 +0000
Message-ID: <461178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461178
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lima-vm/lima/compare/v1.2.2...v2.0.2

Releases

- https://github.com/lima-vm/lima/releases/tag/v2.0.0
- https://github.com/lima-vm/lima/releases/tag/v2.0.1
- https://github.com/lima-vm/lima/releases/tag/v2.0.2

2.0.0 replaced a call to the external pkill command with an internal function.
This change conflicts with the current nixpkgs patch.

Supersedes #460087
Updates #458941

## Things done
```console
> nix-build --attr pkgs.lima.passthru.tests
...
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 2.0.1 in the output of the command /nix/store/430cb307aas1i4abd4zaa90f7h858abj-lima-2.0.1/bin/limactl --version
limactl version 2.0.1
Finished versionCheckPhase
WARN[0000] unable to determine host timezone, falling back to default value
INFO[0000] "templates/default.yaml": OK
building '/nix/store/qx8d39n3wr5cx6fcp45k43khkyg40m48-actual.drv'...
WARN[0000] unable to determine host timezone, falling back to default value
WARN[0000] unable to determine host timezone, falling back to default value
building '/nix/store/3r6a237qs50j4vfg1x481wcqrm3m5lny-equal-contents-limactl-also-detects-additional-guest-agents-if-specified.drv'...
Checking:
limactl also detects additional guest agents if specified
expected /nix/store/v59hvrd24rsxw8nd13fd408ps0m436bz-expected and actual /nix/store/ibb8wpwcaamrmahizgnywzp5s6ygshdn-actual match.
OK
/nix/store/lk41ppi1107k3ig6cgvxj1ppp4d48f1v-equal-contents-limactl-also-detects-additional-guest-agents-if-specified
/nix/store/7k7pvj3pmzqdkhc9lq05hn8asfr6l09l-equal-contents-limactl-only-detects-host-s-architecture-guest-agent-by-default
```
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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

cc: @voanhduy1512
[Imported mentions](https://github.com/NixOS/nixpkgs/pull/460087#issuecomment-3508521405): @aaschmid, @tricktron @devusb

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/461178
base-commit: 543d5961c3d192dcd1323a5870d065815491b7df
