From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.54.0 -> 3.54.1
Date: Mon, 23 Nov 2026 13:22:18 +0000
Message-ID: <585237.c7102439225@nixpkgs.nixlore.dev>
In-Reply-To: <585237@nixpkgs.nixlore.dev>
References: <585237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585237#issuecomment-7102439225
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-585237-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-585237-to-staging-26.05
git switch --create backport-585237-to-staging-26.05
git cherry-pick -x a52f74f45b6ff4ac0fc6ed0ce24b1c6495560966
```
