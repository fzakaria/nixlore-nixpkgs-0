From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-26.05] deskflow: Refactor to add Darwin support
Date: Sat, 26 Sep 2026 10:02:04 +0000
Message-ID: <567129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567129
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual cherry-pick backport of #535029 to `release-26.05`.

Cherry-picking #535029 alone onto `release-26.05` conflicted, since its diff assumes two earlier deskflow commits that hadn't been backported yet. This PR backports the full chain so `release-26.05`'s `deskflow` matches `master` exactly:

- 9a792a7ac3a4 deskflow: Run tests sequentially to prevent race conditions
- c23b6d8f1b0e deskflow: Add @shymega to maintainers list
- 08699b49e7ff deskflow: Refactor to add Darwin support (#535029)

**Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567129
base-commit: 17a25e1e8a981ca7a3cbe14a2aa7705dd7106d13
