From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxStable: 1.30.4 -> 1.30.5, nginxMainline: 1.31.4 -> 1.31.5
Date: Fri, 18 Sep 2026 16:35:48 +0000
Message-ID: <563625.c5733082475@nixpkgs.nixlore.dev>
In-Reply-To: <563625@nixpkgs.nixlore.dev>
References: <563625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563625#issuecomment-5733082475
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-563625-to-release-26.05 origin/release-26.05
cd .worktree/backport-563625-to-release-26.05
git switch --create backport-563625-to-release-26.05
git cherry-pick -x d0723cadfde8d5bb14fc552084975f5a2b4aa81e 88f208323018b54e901d4dda81f3f182b9aaa896
```
