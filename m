From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: drop relrod
Date: Wed, 21 Oct 2026 23:49:57 +0000
Message-ID: <577115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577115
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576595.

@relrod was last active in nixpkgs in [March 2019](https://github.com/NixOS/nixpkgs/issues?q=commenter%3Arelrod). That is well past the 3 months in the [maintainer README](https://github.com/NixOS/nixpkgs/tree/master/maintainers#losing-maintainer-status), so they can be removed as a maintainer.

@relrod, you have a week (**_until Oct 28, 2026_**) to object to this. Even if this goes through, you're welcome back anytime.
```
rg "relrod"
maintainers/maintainer-list.nix
24851:  relrod = {
24853:    github = "relrod";

pkgs/by-name/eb/eb-garamond/package.nix
54:      relrod

pkgs/by-name/fl/fldigi/package.nix
64:      relrod

pkgs/by-name/ha/hamlib_3/package.nix
81:    maintainers = with lib.maintainers; [ relrod ];

pkgs/by-name/ha/hamlib_4/package.nix
86:      relrod

pkgs/by-name/ht/htop/package.nix
96:      relrod

pkgs/by-name/mi/minimodem/package.nix
60:    maintainers = with lib.maintainers; [ relrod ];

pkgs/by-name/mo/monitoring-plugins/package.nix
102:      relrod

pkgs/by-name/na/nagios/package.nix
87:      relrod

pkgs/by-name/po/poly/package.nix
53:    maintainers = with lib.maintainers; [ relrod ];

pkgs/by-name/sc/screenfetch/package.nix
97:    maintainers = with lib.maintainers; [ relrod ];

pkgs/by-name/so/source-code-pro/package.nix
27:    maintainers = with lib.maintainers; [ relrod ];

pkgs/development/python-modules/httpie/default.nix
132:      relrod
```
`eb-garamond`, `hamlib_4`, `htop`, `monitoring-plugins`, `nagios` and `python3Packages.httpie` keep their other maintainers. After this PR, `fldigi`, `hamlib_3`, `minimodem`, `poly`, `screenfetch` and `source-code-pro` have no maintainers. They are tracked in #576945.

Prepared with AI assistance: Claude Code (claude-opus-5-5). I reviewed the change myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577115
base-commit: 0657ebd01dc36a8d4cdead2b72b375f250f8a38d
