From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] systemd: fix `/etc/localtime` symlink
Date: Sat, 04 Apr 2026 09:07:54 +0000
Message-ID: <506481.c4186808969@nixpkgs.nixlore.dev>
In-Reply-To: <506481@nixpkgs.nixlore.dev>
References: <506481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506481#issuecomment-4186808969
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-506481-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-506481-to-staging-25.11
git switch --create backport-506481-to-staging-25.11
git cherry-pick -x 2fb95a568c107c7074f2d4ed25e63b6deaa496d2 4268e25679f320d9434d0bdec0d2d49719c09c5c
```
