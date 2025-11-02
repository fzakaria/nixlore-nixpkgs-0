From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: 21.1.18 -> 21.1.20
Date: Sun, 02 Nov 2025 18:33:10 +0000
Message-ID: <457804.c3478170672@nixpkgs.nixlore.dev>
In-Reply-To: <457804@nixpkgs.nixlore.dev>
References: <457804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457804#issuecomment-3478170672
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-457804-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-457804-to-staging-25.05
git switch --create backport-457804-to-staging-25.05
git cherry-pick -x 6fd9ec48b661c775591e0d3222834c1bfbae2e2d
```
