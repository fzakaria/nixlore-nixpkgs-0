From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: remove +1 footer
Date: Fri, 18 Jul 2025 07:28:57 +0000
Message-ID: <426306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426306
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The footer has the following problems:
- It's not consistently added in all PRs, for example backports or those where the template is not used. Inconsistency in a voting skews the results.
- It's arguably not effective, because people use reactions naturally to interact with PRs anyway. As long as there are multiple different reaction types, what does it mean that one PR [has 20+ :+1:](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr%20is%3Aopen%20sort%3Areactions-%2B1-desc), but another has [22 :tada:](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr%20is%3Aopen%20sort%3Areactions-tada-desc)? The latter won't show up in the ranking for :+1:, so at the minimum confusing. [Same for :heart:](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr%20is%3Aopen%20sort%3Areactions-heart-desc).
- It's not useful to determine priority as in "higher number of votes should be merged". A PR's quality should be determined independently of votes - when it's good, it will be merged. The [currently most upvoted PR](https://github.com/NixOS/nixpkgs/pull/363992) has serious issues, so this invites drive-by questions like "Why isn't this merged, given the number of upvotes?".

This came out of the discussion in https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213294001. This is controversial, so this PR seeks to clarify whether we still want that footer going forward or not.

If merged, this should also be merged: https://github.com/nix-community/nixpkgs-update/pull/481

For reference, this was introduced in https://github.com/NixOS/nixpkgs/pull/203969 based on https://github.com/NixOS/nix.dev/issues/359.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and others READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/426306
base-commit: ad20a3585a3402af241cfb2f758711945d0a725c
