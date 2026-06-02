From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python315: 3.15.0b1 -> 3.15.0b2
Date: Tue, 02 Jun 2026 20:46:44 +0000
Message-ID: <527282.c4606879452@nixpkgs.nixlore.dev>
In-Reply-To: <527282@nixpkgs.nixlore.dev>
References: <527282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527282#issuecomment-4606879452
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-527282-to-release-25.11 origin/release-25.11
cd .worktree/backport-527282-to-release-25.11
git switch --create backport-527282-to-release-25.11
git cherry-pick -x b04a32132e200a76b85c8f2a82fcb042b2baf8d3
```
