From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "lib/systems: move kernel configuration out of the platform structure"
Date: Tue, 16 Jun 2026 00:57:39 +0000
Message-ID: <532148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532148
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 31d1d80b3fb5ca92da5836376cae81fa523da428 from #530133

As per https://github.com/NixOS/nixpkgs/pull/530133#discussion_r3417428329 I think we should revert this for now, then consider how to re-apply with `lib.trivial.oldestSupportedRelease` in mind.

TL;DR it should be possible for `lib.systems.elaborate` to re-elaborate a platform elaborated by another (older) instance of `lib`.


> [!NOTE]
> I'd prefer to merge #532194 instead of this one

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532148
base-commit: 5a21d1bfeeeeba343204117aad149718eb3d235f
