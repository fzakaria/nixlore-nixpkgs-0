From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luau: 0.726 -> 0.732
Date: Sun, 09 Aug 2026 14:47:16 +0000
Message-ID: <548295.c5232104024@nixpkgs.nixlore.dev>
In-Reply-To: <548295@nixpkgs.nixlore.dev>
References: <548295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548295#issuecomment-5232104024
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-548295-to-release-26.05 origin/release-26.05
cd .worktree/backport-548295-to-release-26.05
git switch --create backport-548295-to-release-26.05
git cherry-pick -x 5a05d096dbd57272bdd22280f8e1d1cfa7cc8000
```
