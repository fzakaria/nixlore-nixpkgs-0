From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnspython: 2.9.1 -> 2.9.2
Date: Sat, 21 Nov 2026 15:35:48 +0000
Message-ID: <591186.c7064998420@nixpkgs.nixlore.dev>
In-Reply-To: <591186@nixpkgs.nixlore.dev>
References: <591186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591186#issuecomment-7064998420
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-591186-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-591186-to-staging-26.05
git switch --create backport-591186-to-staging-26.05
git cherry-pick -x 7f0ce4617646270a5d585a93b351378d4a13c528
```
