From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 3.2.1 -> 3.2.2
Date: Sun, 07 Dec 2025 10:27:49 +0000
Message-ID: <446931.c3621895287@nixpkgs.nixlore.dev>
In-Reply-To: <446931@nixpkgs.nixlore.dev>
References: <446931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446931#issuecomment-3621895287
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-446931-to-release-25.05 origin/release-25.05
cd .worktree/backport-446931-to-release-25.05
git switch --create backport-446931-to-release-25.05
git cherry-pick -x e9e8affbcbe8545cab57cd09fbe82088ba7ea9e8
```
