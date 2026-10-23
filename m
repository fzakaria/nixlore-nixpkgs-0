From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] percona-server: 8.4.10-10 -> 8.4.11-11
Date: Fri, 23 Oct 2026 08:09:30 +0000
Message-ID: <557044.c6360474270@nixpkgs.nixlore.dev>
In-Reply-To: <557044@nixpkgs.nixlore.dev>
References: <557044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557044#issuecomment-6360474270
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-557044-to-release-26.05 origin/release-26.05
cd .worktree/backport-557044-to-release-26.05
git switch --create backport-557044-to-release-26.05
git cherry-pick -x 35fa9e2824863089c55d6358914bb54247653346
```
