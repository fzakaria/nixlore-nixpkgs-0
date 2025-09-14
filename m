From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_21: 21.1.0 -> 21.1.1
Date: Sun, 14 Sep 2025 06:59:30 +0000
Message-ID: <442773.c3289284071@nixpkgs.nixlore.dev>
In-Reply-To: <442773@nixpkgs.nixlore.dev>
References: <442773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442773#issuecomment-3289284071
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442773-to-release-25.05 origin/release-25.05
cd .worktree/backport-442773-to-release-25.05
git switch --create backport-442773-to-release-25.05
git cherry-pick -x 581bc0ab17ee11fb16a840c98a4e77a9995f4267
```
