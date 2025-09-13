From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_xanmod: customize update commit body
Date: Sat, 13 Sep 2025 09:24:39 +0000
Message-ID: <442579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442579
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the update bot picks this up, but I think this would be useful by itself.

Tested the script with both variants, which produces the following commit messages:
```shellSession
nix-shell maintainers/scripts/update.nix --argstr package linux_xanmod --argstr commit true
```
```md
linux_xanmod: 6.12.46 -> 6.12.47

- Changelog: https://dl.xanmod.org/changelog/6.12/ChangeLog-6.12.47-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.46-xanmod1..6.12.47-xanmod1?from_project_id=51590166
```
```shellSession
nix-shell maintainers/scripts/update.nix --argstr package linux_xanmod_latest --argstr commit true
```
```md
linux_xanmod_latest: 6.16.6 -> 6.16.7

- Changelog: https://dl.xanmod.org/changelog/6.16/ChangeLog-6.16.7-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.16.6-xanmod1..6.16.7-xanmod1?from_project_id=51590166
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/442579
base-commit: 68f70bd72c853ee345bbf58df07f48af3f4af6e2
