From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime_36: 36.0.11 -> 36.0.12
Date: Fri, 10 Jul 2026 20:35:40 +0000
Message-ID: <537669.c4939337126@nixpkgs.nixlore.dev>
In-Reply-To: <537669@nixpkgs.nixlore.dev>
References: <537669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537669#issuecomment-4939337126
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537669-to-release-26.05 origin/release-26.05
cd .worktree/backport-537669-to-release-26.05
git switch --create backport-537669-to-release-26.05
git cherry-pick -x 9a3c1f06223594adfa8239ba155cb2b038ef339c
```
