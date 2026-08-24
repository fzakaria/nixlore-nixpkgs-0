From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splayer-next: init at 1.0.0, drop splayer
Date: Mon, 24 Aug 2026 02:04:01 +0000
Message-ID: <551762.c5389873241@nixpkgs.nixlore.dev>
In-Reply-To: <551762@nixpkgs.nixlore.dev>
References: <551762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551762#issuecomment-5389873241
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551762-to-release-26.05 origin/release-26.05
cd .worktree/backport-551762-to-release-26.05
git switch --create backport-551762-to-release-26.05
git cherry-pick -x 554dbfc045763d85af0f7cd409624b5d66e6d7b1 b5894e05e5b8fe4efe2d96a4ecc96bd047277f41
```
