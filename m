From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glab: 1.61.0 -> 1.62.0, cleanup
Date: Sat, 19 Jul 2025 09:11:58 +0000
Message-ID: <426485.c3092199930@nixpkgs.nixlore.dev>
In-Reply-To: <426485@nixpkgs.nixlore.dev>
References: <426485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426485#issuecomment-3092199930
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426485-to-release-25.05 origin/release-25.05
cd .worktree/backport-426485-to-release-25.05
git switch --create backport-426485-to-release-25.05
git cherry-pick -x 5deeec2a14e776e6f26081eeba102657c3a87b74 bbe778f5d8fe9357446f9af1b896f232412c50ce bdb5a8b07ab35609df534ed7a3874b8e20e8d25e b3f6d66b504a62093086ef32a55d19f917e25a6c 595e2e9581b660f9dd37f7e7983e9298b0986fb4
```
