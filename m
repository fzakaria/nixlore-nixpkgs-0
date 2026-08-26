From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd-operator: 0.57.0 -> 0.58.1
Date: Wed, 26 Aug 2026 04:15:32 +0000
Message-ID: <555333.c5420505664@nixpkgs.nixlore.dev>
In-Reply-To: <555333@nixpkgs.nixlore.dev>
References: <555333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555333#issuecomment-5420505664
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555333-to-release-26.05 origin/release-26.05
cd .worktree/backport-555333-to-release-26.05
git switch --create backport-555333-to-release-26.05
git cherry-pick -x 188a6d87daf9838b0a656d24a6bf1b13ebd50fb1
```
