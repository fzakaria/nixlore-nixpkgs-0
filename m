From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.22.0 -> 22.22.1
Date: Sat, 07 Mar 2026 07:08:03 +0000
Message-ID: <497389.c4015792507@nixpkgs.nixlore.dev>
In-Reply-To: <497389@nixpkgs.nixlore.dev>
References: <497389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497389#issuecomment-4015792507
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-497389-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-497389-to-staging-25.11
git switch --create backport-497389-to-staging-25.11
git cherry-pick -x 6361bf7e42f246c81f303c663b2f1d555eaba0f0
```
