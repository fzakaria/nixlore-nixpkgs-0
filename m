From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: add withVimKeys
Date: Thu, 18 Dec 2025 13:48:04 +0000
Message-ID: <471886.c3670374665@nixpkgs.nixlore.dev>
In-Reply-To: <471886@nixpkgs.nixlore.dev>
References: <471886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471886#issuecomment-3670374665
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471886-to-release-25.11 origin/release-25.11
cd .worktree/backport-471886-to-release-25.11
git switch --create backport-471886-to-release-25.11
git cherry-pick -x b6581cc7e458e3d4e2d9a9a9ae997d093df2a52e
```
