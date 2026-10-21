From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: drop mbode
Date: Wed, 21 Oct 2026 23:18:33 +0000
Message-ID: <577104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577104
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576595.

@mbode was last active in nixpkgs in [November 2018](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+author%3Ambode). That is well past the 3 months in the [maintainer README](https://github.com/NixOS/nixpkgs/tree/master/maintainers#losing-maintainer-status), so they can be removed as a maintainer.

@mbode, you have a week (**_until Oct 28, 2026_**) to object to this. Even if this goes through, you're welcome back anytime.
```
rg "mbode"
maintainers/maintainer-list.nix
18742:  mbode = {
18744:    github = "mbode";

pkgs/by-name/aw/aws-rotate-key/package.nix
36:    maintainers = [ lib.maintainers.mbode ];

pkgs/by-name/cl/click/package.nix
37:    maintainers = [ lib.maintainers.mbode ];

pkgs/by-name/do/doitlive/package.nix
33:    maintainers = with lib.maintainers; [ mbode ];

pkgs/by-name/fl/flink/package.nix
45:      mbode

pkgs/by-name/ko/kontemplate/package.nix
26:      mbode

pkgs/by-name/st/stern/package.nix
57:      mbode

pkgs/by-name/te/terraform-landscape/package.nix
20:      mbode

pkgs/by-name/ve/velero/package.nix
57:      mbode

pkgs/development/python-modules/click-completion/default.nix
45:    maintainers = with lib.maintainers; [ mbode ];

pkgs/development/python-modules/click-didyoumean/default.nix
32:    maintainers = with lib.maintainers; [ mbode ];

pkgs/development/python-modules/shellingham/default.nix
44:    maintainers = with lib.maintainers; [ mbode ];
```
`flink`, `kontemplate`, `stern` and `terraform-landscape` keep their other maintainers. After this PR, `aws-rotate-key`, `click`, `doitlive`, `velero`, `python3Packages.click-completion`, `python3Packages.click-didyoumean` and `python3Packages.shellingham` have no maintainers. They are tracked in #576945.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577104
base-commit: ebea73f5de7dfe7f86eff96a44747476b5084a42
