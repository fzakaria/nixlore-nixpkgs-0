From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zip-zstd-rar: 26.02-v1.5.7-R2 -> 26.05-v1.5.7-R1
Date: Tue, 03 Nov 2026 00:20:20 +0000
Message-ID: <582432.c6591958906@nixpkgs.nixlore.dev>
In-Reply-To: <582432@nixpkgs.nixlore.dev>
References: <582432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582432#issuecomment-6591958906
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-582432-to-release-26.05 origin/release-26.05
cd .worktree/backport-582432-to-release-26.05
git switch --create backport-582432-to-release-26.05
git cherry-pick -x 1d8cf0f411ad95f5eddc68a6605ac0e15bee0777
```
