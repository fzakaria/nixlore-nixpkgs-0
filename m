From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.djangorestframework: 3.18.1 -> 3.18.3
Date: Thu, 15 Oct 2026 11:58:31 +0000
Message-ID: <574121.c6191503898@nixpkgs.nixlore.dev>
In-Reply-To: <574121@nixpkgs.nixlore.dev>
References: <574121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574121#issuecomment-6191503898
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574121-to-release-26.05 origin/release-26.05
cd .worktree/backport-574121-to-release-26.05
git switch --create backport-574121-to-release-26.05
git cherry-pick -x 511964122e795e3adc154125dfb0391845af007c
```
