From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: drop vmchale
Date: Thu, 22 Oct 2026 08:53:33 +0000
Message-ID: <577246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577246
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576595.

@vmchale was last active in nixpkgs in [August 2018](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+author%3Avmchale). That is well past the 3 months in the [maintainer README](https://github.com/NixOS/nixpkgs/tree/master/maintainers#losing-maintainer-status), so they can be removed as a maintainer.

@vmchale, you have a week (**_until Oct 29, 2026_**) to object to this. Even if this goes through, you're welcome back anytime.
```
rg "vmchale"
maintainers/maintainer-list.nix
31219:  vmchale = {
31221:    github = "vmchale";

pkgs/applications/editors/vim/plugins/generated.nix
1308:      owner = "vmchale";
1313:    meta.homepage = "https://github.com/vmchale/ats-vim/";
5229:      owner = "vmchale";
5234:    meta.homepage = "https://github.com/vmchale/dhall-vim/";

pkgs/applications/editors/vim/plugins/vim-plugin-names
94:https://github.com/vmchale/ats-vim/,,
374:https://github.com/vmchale/dhall-vim/,,

pkgs/development/haskell-modules/configuration-common.nix
1940:  # https://github.com/vmchale/libarchive/issues/20
2778:  # https://github.com/vmchale/lzlib/issues/1

pkgs/development/idris-modules/comonad.nix
11:    owner = "vmchale";
19:    homepage = "https://github.com/vmchale/comonad";

pkgs/development/idris-modules/composition.nix
14:    owner = "vmchale";
22:    homepage = "https://github.com/vmchale/composition";

pkgs/development/idris-modules/permutations.nix
11:    owner = "vmchale";
19:    homepage = "https://github.com/vmchale/permutations";

pkgs/development/idris-modules/recursion_schemes.nix
24:    owner = "vmchale";
32:    homepage = "https://github.com/vmchale/recursion_schemes";
```
They don't maintain any packages, so this only touches `maintainer-list.nix`. The other hits are upstream source URLs and issue links for their own projects.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577246
base-commit: 985e760fd5222f71997245a4f5d49522e755cbb4
