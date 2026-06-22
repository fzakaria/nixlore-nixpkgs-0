From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: 1.3.19-stable -> 1.3.20-stable
Date: Mon, 22 Jun 2026 14:58:23 +0000
Message-ID: <534143.c4769665682@nixpkgs.nixlore.dev>
In-Reply-To: <534143@nixpkgs.nixlore.dev>
References: <534143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534143#issuecomment-4769665682
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534143-to-release-26.05 origin/release-26.05
cd .worktree/backport-534143-to-release-26.05
git switch --create backport-534143-to-release-26.05
git cherry-pick -x f670d66e77157f383785fe7376d00c102f4d2b30
```
