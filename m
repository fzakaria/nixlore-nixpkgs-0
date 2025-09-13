From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-25.05] treewide: add --extra-experimental-features nix-command to nix hash invocations
Date: Sat, 13 Sep 2025 18:03:13 +0000
Message-ID: <442689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442689
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #421823 to `release-25.05`.

I resolved merge conflicts, so the cherry-pick check will fail.

Also note that because I'm only concerned with unblocking automatic backports for these packages, I didn't backport changes to files that didn't exist under the same name in master as in stable (e.g. if there was a non-backported by-name migration).

- [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
    * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/442689
base-commit: 33a3182b99a11c4ca4b0654f1ebc1fd712bad0b6
