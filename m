From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: drop yuriaisaka
Date: Wed, 21 Oct 2026 22:43:33 +0000
Message-ID: <577083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577083
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: #576595

@yuriaisaka was last active in nixpkgs in [March 2018](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+author%3Ayuriaisaka+). That is well past the 3 months in the [maintainer README](https://github.com/NixOS/nixpkgs/tree/master/maintainers?rgh-link-date=2026-10-21T22%3A35%3A23Z#losing-maintainer-status), so they can be removed as a maintainer.

@yuriaisaka, you have a week (***until Oct 28, 2026***) to object to this. Even if this goes through, you're welcome back anytime.
```
❯ rg yuriaisaka
maintainers/maintainer-list.nix
32820:  yuriaisaka = {
32822:    github = "yuriaisaka";

pkgs/by-name/mi/microsoft-gsl/package.nix
44:      yuriaisaka

pkgs/tools/inputmethods/skk/skk-dicts/default.nix
84:            yuriaisaka

pkgs/by-name/im/imagej/package.nix
89:    maintainers = with lib.maintainers; [ yuriaisaka ];

pkgs/by-name/sk/skktools/package.nix
11:# Note (2017-10-24, yuriaisaka):
63:    maintainers = with lib.maintainers; [ yuriaisaka ];

pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
141:      yuriaisaka

pkgs/development/python-modules/autoflake/default.nix
40:    maintainers = with lib.maintainers; [ yuriaisaka ];

pkgs/by-name/li/libskk/package.nix
72:    maintainers = with lib.maintainers; [ yuriaisaka ];

pkgs/development/python-modules/pybind11/3_0.nix
117:      yuriaisaka

pkgs/development/python-modules/pybind11/default.nix
117:      yuriaisaka
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577083
base-commit: 95f14b57642a9b385a2fbf1f0702604fda8f38ef
