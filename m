From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.35.0 -> 8.36.0
Date: Sat, 21 Nov 2026 10:36:31 +0000
Message-ID: <591136.c7061352059@nixpkgs.nixlore.dev>
In-Reply-To: <591136@nixpkgs.nixlore.dev>
References: <591136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591136#issuecomment-7061352059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-591136-to-release-26.05 origin/release-26.05
cd .worktree/backport-591136-to-release-26.05
git switch --create backport-591136-to-release-26.05
git cherry-pick -x 9c5ff6a9fe00f5b8a3e391da15870a7077b96373
```
