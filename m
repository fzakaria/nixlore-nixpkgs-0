From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 2.8.7 -> 2.8.8
Date: Tue, 26 May 2026 00:26:51 +0000
Message-ID: <523690.c4538411649@nixpkgs.nixlore.dev>
In-Reply-To: <523690@nixpkgs.nixlore.dev>
References: <523690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523690#issuecomment-4538411649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-523690-to-release-26.05 origin/release-26.05
cd .worktree/backport-523690-to-release-26.05
git switch --create backport-523690-to-release-26.05
git cherry-pick -x e1ea2e5ee3decc21eaf91862bd3de37701e57595
```
