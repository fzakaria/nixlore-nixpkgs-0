From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] [Backport release-25.05] bookstack: 24.12.1 -> 25.07.2; nixosTests.bookstack: init; nixos/bookstack: refactor and update
Date: Sun, 31 Aug 2025 14:25:21 +0000
Message-ID: <438927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438927
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #389071, #425619, #422309, #430276, #434912, and #438136 to `release-25.05`.

@savyajha I've also backported the NixOS module changes in full, please advise if some or all of them should not be backported.

- [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
    * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/438927
base-commit: 533da0d23bdb624160c79174474a8d644abb28f2
