From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium,chromedriver: 157.0.8103.78 -> 158.0.8127.36
Date: Tue, 17 Nov 2026 21:38:44 +0000
Message-ID: <589630.c6961741635@nixpkgs.nixlore.dev>
In-Reply-To: <589630@nixpkgs.nixlore.dev>
References: <589630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589630#issuecomment-6961741635
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-589630-to-release-26.05 origin/release-26.05
cd .worktree/backport-589630-to-release-26.05
git switch --create backport-589630-to-release-26.05
git cherry-pick -x 2d006fdce97aa25077a99f03d77a89a50487863c 5356311f878b7192989d0eb276bc06d5f63674dc
```
