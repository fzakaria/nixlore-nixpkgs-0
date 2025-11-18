From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord(-vencord): bump electron to v37
Date: Tue, 18 Nov 2025 22:33:39 +0000
Message-ID: <459739.c3549710503@nixpkgs.nixlore.dev>
In-Reply-To: <459739@nixpkgs.nixlore.dev>
References: <459739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459739#issuecomment-3549710503
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-459739-to-release-25.05 origin/release-25.05
cd .worktree/backport-459739-to-release-25.05
git switch --create backport-459739-to-release-25.05
git cherry-pick -x 30e8e817989c7ae2b427dca7f978fff6db3b934e 9eec9c1c29d6a0f98a1de2a840bd880c163c857d
```
