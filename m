From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-keepassxc: 0.14.1 -> 0.14.2
Date: Sun, 22 Mar 2026 17:08:05 +0000
Message-ID: <502219.c4106609743@nixpkgs.nixlore.dev>
In-Reply-To: <502219@nixpkgs.nixlore.dev>
References: <502219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502219#issuecomment-4106609743
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-502219-to-release-25.11 origin/release-25.11
cd .worktree/backport-502219-to-release-25.11
git switch --create backport-502219-to-release-25.11
git cherry-pick -x 1463a6f296c4e927b6a1a370c3ede7c3c258022c
```
