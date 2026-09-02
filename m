From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: update various
Date: Wed, 02 Sep 2026 19:15:07 +0000
Message-ID: <557291.c5514985279@nixpkgs.nixlore.dev>
In-Reply-To: <557291@nixpkgs.nixlore.dev>
References: <557291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557291#issuecomment-5514985279
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-557291-to-release-26.05 origin/release-26.05
cd .worktree/backport-557291-to-release-26.05
git switch --create backport-557291-to-release-26.05
git cherry-pick -x 33ab1ada2af94cbf3d7c80f07978db1f15911369
```
