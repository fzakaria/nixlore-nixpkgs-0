From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.32.0 -> 0.33.0
Date: Wed, 01 Oct 2025 12:01:57 +0000
Message-ID: <440071.c3355992199@nixpkgs.nixlore.dev>
In-Reply-To: <440071@nixpkgs.nixlore.dev>
References: <440071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440071#issuecomment-3355992199
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-440071-to-release-25.05 origin/release-25.05
cd .worktree/backport-440071-to-release-25.05
git switch --create backport-440071-to-release-25.05
git cherry-pick -x f5ce6bbea8592084f873914d46cb3a5dacec2374
```
