From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: drop ashalkhakov
Date: Wed, 21 Oct 2026 19:45:06 +0000
Message-ID: <576973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576973
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #576595.

@ashalkhakov was last active in nixpkgs in [April 2015](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+author%3Aashalkhakov). That is well past the 3 months in the [maintainer README](https://github.com/NixOS/nixpkgs/tree/master/maintainers#losing-maintainer-status), so they can be removed as a maintainer.

@ashalkhakov, you have a week (**_until Oct 28, 2026_**) to object to this. Even if this goes through, you're welcome back anytime.
```
rg "ashalkhakov"
maintainers/maintainer-list.nix
2655:  ashalkhakov = {
2657:    github = "ashalkhakov";

pkgs/by-name/gn/gnustep-back/package.nix
45:      ashalkhakov

pkgs/by-name/gn/gnustep-base/package.nix
105:      ashalkhakov

pkgs/by-name/gn/gnustep-gui/package.nix
34:      ashalkhakov

pkgs/by-name/gn/gnustep-libobjc/package.nix
33:      ashalkhakov

pkgs/by-name/gn/gnustep-make/package.nix
46:      ashalkhakov

pkgs/by-name/gn/gnustep-systempreferences/package.nix
28:      ashalkhakov

pkgs/by-name/go/gorm/package.nix
28:      ashalkhakov

pkgs/by-name/gw/gworkspace/package.nix
37:      ashalkhakov

pkgs/by-name/pr/projectcenter/package.nix
41:      ashalkhakov
```
All of these GNUstep packages keep @dblsaiko as a maintainer, so nothing is orphaned.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576973
base-commit: d0ddb216ef2798ff260f8207d6cf769cc630b11a
