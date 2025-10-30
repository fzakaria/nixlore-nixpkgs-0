From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keras: 3.11.3 -> 3.12.0
Date: Thu, 30 Oct 2025 15:31:36 +0000
Message-ID: <456297.c3468621010@nixpkgs.nixlore.dev>
In-Reply-To: <456297@nixpkgs.nixlore.dev>
References: <456297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456297#issuecomment-3468621010
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456297-to-release-25.05 origin/release-25.05
cd .worktree/backport-456297-to-release-25.05
git switch --create backport-456297-to-release-25.05
git cherry-pick -x 31a5d5ccb90dbd8d013c903b0a49e65f03ca7143
```
