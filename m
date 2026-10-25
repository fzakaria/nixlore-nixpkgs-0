From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.13.0 -> 0.14.0
Date: Sun, 25 Oct 2026 14:26:24 +0000
Message-ID: <578717.c6398856679@nixpkgs.nixlore.dev>
In-Reply-To: <578717@nixpkgs.nixlore.dev>
References: <578717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578717#issuecomment-6398856679
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578717-to-release-26.05 origin/release-26.05
cd .worktree/backport-578717-to-release-26.05
git switch --create backport-578717-to-release-26.05
git cherry-pick -x 9d08b3b42e221e54f0ef142ff5115e4639c26a3b
```
