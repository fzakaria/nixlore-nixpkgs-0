From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.9.7 -> 2.9.8
Date: Thu, 29 Oct 2026 01:08:05 +0000
Message-ID: <580177.c6485029466@nixpkgs.nixlore.dev>
In-Reply-To: <580177@nixpkgs.nixlore.dev>
References: <580177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580177#issuecomment-6485029466
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580177-to-release-26.05 origin/release-26.05
cd .worktree/backport-580177-to-release-26.05
git switch --create backport-580177-to-release-26.05
git cherry-pick -x d553f82236c2b151dc8b4b4f60beb77e7ef84927
```
