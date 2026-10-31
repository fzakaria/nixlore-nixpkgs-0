From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ladybird: 0-unstable-2026-10-14 -> 0-unstable-2026-10-24
Date: Sat, 31 Oct 2026 14:12:12 +0000
Message-ID: <578408.c6544500843@nixpkgs.nixlore.dev>
In-Reply-To: <578408@nixpkgs.nixlore.dev>
References: <578408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578408#issuecomment-6544500843
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578408-to-release-26.05 origin/release-26.05
cd .worktree/backport-578408-to-release-26.05
git switch --create backport-578408-to-release-26.05
git cherry-pick -x c206ff57fff7787c1431e99753057ae96b753a47 bc98ebcdc23402f98d12a74d11ad09435b66540c e0e190f8854673945243a9b5d6e6bf7997bd00e8 25384c1062254e4ddfbf511fb001ac57e76b600e
```
