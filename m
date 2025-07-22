From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplipWithPlugin: remove assert
Date: Tue, 22 Jul 2025 06:22:31 +0000
Message-ID: <427183.c3101241834@nixpkgs.nixlore.dev>
In-Reply-To: <427183@nixpkgs.nixlore.dev>
References: <427183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427183#issuecomment-3101241834
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427183-to-release-25.05 origin/release-25.05
cd .worktree/backport-427183-to-release-25.05
git switch --create backport-427183-to-release-25.05
git cherry-pick -x 715d372a0c894b4bd2dbb8a45c5ed0eb4590a028
```
