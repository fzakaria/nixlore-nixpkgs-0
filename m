From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.7 -> 3.7-SP1
Date: Tue, 25 Nov 2025 02:11:50 +0000
Message-ID: <464269.c3573501483@nixpkgs.nixlore.dev>
In-Reply-To: <464269@nixpkgs.nixlore.dev>
References: <464269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464269#issuecomment-3573501483
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-464269-to-release-25.11 origin/release-25.11
cd .worktree/backport-464269-to-release-25.11
git switch --create backport-464269-to-release-25.11
git cherry-pick -x 82374b712db101934e2555c0da06f76345d0a0d4
```
