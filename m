From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: 5.8.2 -> 5.8.3
Date: Sat, 11 Apr 2026 10:40:19 +0000
Message-ID: <505802.c4229284254@nixpkgs.nixlore.dev>
In-Reply-To: <505802@nixpkgs.nixlore.dev>
References: <505802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505802#issuecomment-4229284254
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-505802-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-505802-to-staging-25.11
git switch --create backport-505802-to-staging-25.11
git cherry-pick -x 4c12e84d3f3f12456f9b51ed1d1ab5234cb484fd
```
