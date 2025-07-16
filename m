From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: use `getBin Agda` instead of `Agda.bin`
Date: Wed, 16 Jul 2025 15:50:25 +0000
Message-ID: <425820.c3079236580@nixpkgs.nixlore.dev>
In-Reply-To: <425820@nixpkgs.nixlore.dev>
References: <425820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425820#issuecomment-3079236580
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425820-to-release-25.05 origin/release-25.05
cd .worktree/backport-425820-to-release-25.05
git switch --create backport-425820-to-release-25.05
git cherry-pick -x 4d3c5d0dc3217d356c123080ac0c5ca58002c031
```
