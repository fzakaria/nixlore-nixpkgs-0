From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargazer: 1.3.3 -> 1.3.4
Date: Sun, 09 Nov 2025 05:36:43 +0000
Message-ID: <459670.c3507547359@nixpkgs.nixlore.dev>
In-Reply-To: <459670@nixpkgs.nixlore.dev>
References: <459670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459670#issuecomment-3507547359
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-459670-to-release-25.05 origin/release-25.05
cd .worktree/backport-459670-to-release-25.05
git switch --create backport-459670-to-release-25.05
git cherry-pick -x 56d0c9b875b1fd6fb6718cf4149d6ea0687b063f
```
