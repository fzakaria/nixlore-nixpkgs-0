From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_27: 1.27.4 -> 1.27.5
Date: Wed, 09 Dec 2026 00:56:43 +0000
Message-ID: <599489.c7536438208@nixpkgs.nixlore.dev>
In-Reply-To: <599489@nixpkgs.nixlore.dev>
References: <599489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599489#issuecomment-7536438208
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-599489-to-release-26.05 origin/release-26.05
cd .worktree/backport-599489-to-release-26.05
git switch --create backport-599489-to-release-26.05
git cherry-pick -x 766577bb85de60464be05b253181cc3758933ab2
```
