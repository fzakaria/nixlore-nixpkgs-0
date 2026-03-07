From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix-tlspol: 1.8.26 -> 1.8.27
Date: Sat, 07 Mar 2026 16:46:35 +0000
Message-ID: <497621.c4016891075@nixpkgs.nixlore.dev>
In-Reply-To: <497621@nixpkgs.nixlore.dev>
References: <497621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497621#issuecomment-4016891075
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497621-to-release-25.11 origin/release-25.11
cd .worktree/backport-497621-to-release-25.11
git switch --create backport-497621-to-release-25.11
git cherry-pick -x fbb0dc01cffd990851e16b719eb4899bd08d4b50
```
