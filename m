From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Tue, 08 Sep 2026 22:16:45 +0000
Message-ID: <561437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhysd/actionlint/issues/719#issuecomment-5526734416

due to inactivity on the original actionlint repo, a volunteer (@kjanat) stepped up to maintain a fork (thank you for doing this!)

the currently maintained fork is at https://github.com/kjanat/actionlint

changes: https://github.com/kjanat/actionlint/blob/master/CHANGELOG.md (includes divider for all changes new since last upstream release)

however, consensus has not been established yet among other distros, with arch being the only other distro on this fork, and calling it actionlint-kjanat. most distros are still packaging 1.7.12

open points for discussion:
* what establishes consensus for kjanat's fork being the "canonical" one? see above note, and [current state of repology](https://repology.org/projects/?search=actionlint&maintainer=&category=&inrepo=&notinrepo=&repos=&families=&repos_newest=&families_newest=)
* should actionlint itself be updated to point at the fork, or should there be a new package named after the fork instead?

nice to have (but not required for merge):
* pandoc>=3.8 - https://github.com/NixOS/nixpkgs/issues/461018

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561437
base-commit: 6cda1cd79a85e020ffbfc91433ecd55412832eeb
