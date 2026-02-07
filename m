From: "jmmv" <jmmv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ssh-agent-switcher: init at 1.0.1 (plus shtk: init shtk at 1.7)
Date: Sat, 07 Feb 2026 15:07:31 +0000
Message-ID: <487983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487983
X-GitHub-Login: jmmv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR contains three separate commits:

*    One to create a new package for `ssh-agent-switcher`, which is my end goal. This is a tool to fix ssh-agent handling when working with tmux on remote hosts. This package comes with NixOS configuration integration to make it trivial to start the per-user daemon (per the upstream instructions).

*   Another to create a new package for `shtk`. This is a toolkit for shell scripts, and `ssh-agent-switcher` uses it for its integration tests. Not strictly required as a dependency... but it's nice to have available so that we can make sure the tool works.

*   And a final one to add myself as a maintainer. (This commit is duplicate from https://github.com/NixOS/nixpkgs/pull/487500 so... whichever PR merges first will get it in and the other will need a rebase.)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/487983
base-commit: 1d2ea4d8cf2e145259b88f61eea9eb8d4a7ff6a5
