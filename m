From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: 3.26.4 -> 3.26.6, fix build
Date: Sat, 14 Nov 2026 06:43:31 +0000
Message-ID: <575319.c6873297215@nixpkgs.nixlore.dev>
In-Reply-To: <575319@nixpkgs.nixlore.dev>
References: <575319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575319#issuecomment-6873297215
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-575319-to-release-26.05 origin/release-26.05
cd .worktree/backport-575319-to-release-26.05
git switch --create backport-575319-to-release-26.05
git cherry-pick -x 950cb897dddf4ed47cb7fefc6858f3bf5e458f5b
```
