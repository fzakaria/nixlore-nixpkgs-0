From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libpq: 17.6 -> 18.0
Date: Wed, 24 Sep 2025 10:36:24 +0000
Message-ID: <445761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445761
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PostgreSQL 18 will be released tomorrow, so no release notes, yet.

The new `libpq` version now has OAuth support via `curl`, thus I copied the respective flags and deps from `generic.nix`.

While testing, I noticed that `libkrb5` was broken on FreeBSD, so fixed that as well.

## Things done

- Built on platform:
  - [x] x86_64-linux (pkgs + pkgsStatic)
  - [x] aarch64-linux (pkgs + pkgsStatic)
  - [x] x86_64-darwin (pkgs + pkgsStatic)
  - [x] aarch64-darwin (pkgs + pkgsStatic)
  - [x] x86_64-freebsd (pkgsCross)
- [x] Build PostgREST as an exemplary consumer on x86_64-linux (pkgs + pkgsStatic)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/445761
base-commit: 385b5fff463d7437de68b1b7295a5fc4fe99cdd8
