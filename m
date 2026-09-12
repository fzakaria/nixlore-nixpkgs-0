From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Sat, 12 Sep 2026 21:02:32 +0000
Message-ID: <547612.c5648670369@nixpkgs.nixlore.dev>
In-Reply-To: <547612@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#issuecomment-5648670369
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547612-to-release-26.05 origin/release-26.05
cd .worktree/backport-547612-to-release-26.05
git switch --create backport-547612-to-release-26.05
git cherry-pick -x e351ab90ce70906e787f6de918c2d32715ad9cff 3795763b4239449942610d3aa2d92397d51d193f e97c70d3e2e777ddff111564204bdb9f1edfa827 feccedc4bf7aa9651b8258dd07e2b87ffad1cec1
```
