From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildi-revenge: 26.06.06 -> 26.07.13
Date: Wed, 15 Jul 2026 10:59:30 +0000
Message-ID: <541527.c4979785533@nixpkgs.nixlore.dev>
In-Reply-To: <541527@nixpkgs.nixlore.dev>
References: <541527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541527#issuecomment-4979785533
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541527-to-release-26.05 origin/release-26.05
cd .worktree/backport-541527-to-release-26.05
git switch --create backport-541527-to-release-26.05
git cherry-pick -x faaaaf1dd1e66f0c4924e83e95e07bc812f87014
```
