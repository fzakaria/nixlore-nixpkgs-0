From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 7.1.0.3715 -> 7.1.5.4332
Date: Mon, 27 Jul 2026 21:12:43 +0000
Message-ID: <545084.c5096875954@nixpkgs.nixlore.dev>
In-Reply-To: <545084@nixpkgs.nixlore.dev>
References: <545084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545084#issuecomment-5096875954
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545084-to-release-26.05 origin/release-26.05
cd .worktree/backport-545084-to-release-26.05
git switch --create backport-545084-to-release-26.05
git cherry-pick -x 2949e11af1c839fe56b3055d45d1535c52064cf9
```
