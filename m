From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maintainers: fix out-of-date github accounts
Date: Mon, 11 Aug 2025 14:18:15 +0000
Message-ID: <432818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432818
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a full check-and-fix of outdated information, but a quick fix for issues highlighted by @zowoq in https://github.com/orgs/nix-community/discussions/1908#discussioncomment-13972992. These two maintainers are used in home-manager, but have out-of-date github info:

> * `carpinchomug` -> [api.github.com/user/101536256](https://api.github.com/user/101536256) -> account deleted
> * `seylerius` -> [api.github.com/user/1145981](https://api.github.com/user/1145981) -> `sableseyler`

---

**maintainers: remove carpinchomug**

No longer has a GitHub account: https://api.github.com/user/101536256 is 404

Has not committed since initially adding themselves as a maintainer, which was done as part of adding libctl:

- 2022-03-17 b792b179ae7e5e75d8396db51a3a2df989b444df
- 2022-03-17 9cdf795143a2ca42e32f42801e09f5f738660fed

libctl therefore has no listed maintainers.

In home-manager, they also added one module: https://github.com/nix-community/home-manager/pull/3353 (opened 2022-10-25, merged 2024-03-10)

In https://github.com/nix-community/home-manager/pull/7660 usage of `lib.maintainers.carpinchomug` was dropped by @khaneliman.

---

**maintainers: update seylerius's github**

As per https://api.github.com/user/1145981

cc @sableseyler

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/432818
base-commit: 865725e5440817280b9dd72d4a3f5548dd8629c4
