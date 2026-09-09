From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: 0.13.0 -> 0.14.0
Date: Wed, 09 Sep 2026 09:21:07 +0000
Message-ID: <543151.c5599513044@nixpkgs.nixlore.dev>
In-Reply-To: <543151@nixpkgs.nixlore.dev>
References: <543151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543151#issuecomment-5599513044
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-543151-to-release-26.05 origin/release-26.05
cd .worktree/backport-543151-to-release-26.05
git switch --create backport-543151-to-release-26.05
git cherry-pick -x 0eed29cb51eb0f2045500763329753618387854a
```
