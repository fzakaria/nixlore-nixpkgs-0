From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/README: document nixpkgs-merge-bot
Date: Sat, 01 Nov 2025 22:48:06 +0000
Message-ID: <457657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457657
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the old [nixpkgs-merge-bot] repo out of use and [being shut down](https://github.com/NixOS/nixpkgs-merge-bot/issues/246), I've ported the relevant documentation to nixpkgs' CI README.

Based on the old wording, but updated to reflect the current reality. I've also gone over the wording and tried to improve or simplify where possible.

Importantly, this preserves the "approval policy" for the merge bot, originally documented in https://github.com/NixOS/nixpkgs-merge-bot/pull/227. I've slightly simplified the wording, now that @NixOS/nixpkgs-core are the primary authority on nixpkgs.

> [!NOTE]
> PRs like https://github.com/NixOS/nixpkgs/pull/451324 and https://github.com/NixOS/nixpkgs/pull/451362 will need to sync with this PR to keep the documented "constraints" list up-to-date.

[nixpkgs-merge-bot]: https://github.com/NixOS/nixpkgs-merge-bot

## Things done

- [x] Cross referenced https://github.com/NixOS/nixpkgs-merge-bot
- [x] Ran `treefmt`
- [x] Fits [CONTRIBUTING.md]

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
GitHub: https://github.com/NixOS/nixpkgs/pull/457657
base-commit: 6dc66364c36fc896b37d3bd1c9d32c350e2bccb3
