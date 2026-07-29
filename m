From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: 0.26.1 -> 0.26.2
Date: Wed, 29 Jul 2026 08:29:38 +0000
Message-ID: <546889.c5115075983@nixpkgs.nixlore.dev>
In-Reply-To: <546889@nixpkgs.nixlore.dev>
References: <546889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546889#issuecomment-5115075983
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546889-to-release-26.05 origin/release-26.05
cd .worktree/backport-546889-to-release-26.05
git switch --create backport-546889-to-release-26.05
git cherry-pick -x 26057afe9d40ddbde21c1ee434c31061121b58e7
```
