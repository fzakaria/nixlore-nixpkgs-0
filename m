From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-25.05] openvpn3: 24.1 -> 25; add `passthru.updateScript`
Date: Mon, 21 Jul 2025 23:49:00 +0000
Message-ID: <427271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427271
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #402044 and #426972 to `release-25.05`.

* Release notes: https://codeberg.org/OpenVPN/openvpn3-linux/releases/tag/v25. Note that there aren't breaking changes, only a deprecation and some enhancements.

- [ ] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
    * Even as a non-committer, if you find that it is not acceptable, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427271
base-commit: 3c90f66dd57eed12b6d13b3e467ab747c5550261
