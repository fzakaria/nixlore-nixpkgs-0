From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Wed, 16 Jul 2025 16:30:25 +0000
Message-ID: <425831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current template is just way too long to be useful. It's especially hard to read while still drafting the PR in the textbox. This PR improves this. Yes, some things are cut short, but we don't need to cover everything in this template. That's why we have the contribution guidelines. And we all know that we must regularly point to these guidelines anyway, so leaving a few details out here won't make a big difference that way. But it will make a big difference for readability.

TODO:
- ~~[ ] The first commit needs adjustment on r-ryantm's side, where the footer is already added as well: https://github.com/nix-community/nixpkgs-update/pull/481~~

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested:
  - [ ] [NixOS test][1] in [nixos/tests][2]
  - [ ] [package tests][3] at `passthru.tests`
  - [ ] tests in [lib/tests][4] or [pkgs/test][5] for functions and "core" functionality
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage][7].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [Nixpkgs 25.11 Release Notes][nixpkgs-25.11]
  - [ ] Package update: when the change is major or breaking.
- [NixOS 25.11 Release Notes][nixos-25.11]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md][A], [pkgs/README.md][B], [maintainers/README.md][C] and others READMEs.

[1]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[2]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[3]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[4]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[5]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[6]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package
[7]: https://github.com/Mic92/nixpkgs-review#usage

[nixos-25.11]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md
[nixpkgs-25.11]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md

[A]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[B]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[C]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/425831
base-commit: 4102ad72909fd1cb48e5bcada71786228e5c50e1
