From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpgate: 0.30.0 -> 0.30.4
Date: Fri, 06 Nov 2026 14:04:06 +0000
Message-ID: <583573.c6686680394@nixpkgs.nixlore.dev>
In-Reply-To: <583573@nixpkgs.nixlore.dev>
References: <583573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583573#issuecomment-6686680394
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583573-to-release-26.05 origin/release-26.05
cd .worktree/backport-583573-to-release-26.05
git switch --create backport-583573-to-release-26.05
git cherry-pick -x e116774339c85b3e95e7d14cb8ab7ee58246a2c8
```
