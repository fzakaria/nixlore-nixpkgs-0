From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] github/labeler: auto-tag backports for labeler
Date: Sat, 20 Dec 2025 18:25:55 +0000
Message-ID: <472781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472781
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The labeler reads its config from the PR's base branch. Therefore, its config files need to be kept in sync across development branches, like other CI files.

See discussion: https://github.com/NixOS/nixpkgs/pull/472196#issuecomment-3675933613

After this PR, we will need to manually backport `master`'s copy of the labeler config files to the release branches.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472781
base-commit: cab52b36dca5a5a368f05bd03fca0b543b5b9a3e
