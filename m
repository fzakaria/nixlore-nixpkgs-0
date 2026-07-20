From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.2.0389 -> 9.2.0541
Date: Mon, 20 Jul 2026 05:31:16 +0000
Message-ID: <525069.c5019086719@nixpkgs.nixlore.dev>
In-Reply-To: <525069@nixpkgs.nixlore.dev>
References: <525069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525069#issuecomment-5019086719
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-525069-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-525069-to-staging-26.05
git switch --create backport-525069-to-staging-26.05
git cherry-pick -x fea17e2a81c81a3a8141d23f4dc306d246db9487
```
