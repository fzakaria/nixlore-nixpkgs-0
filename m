From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipe-it: 8.3.6 -> 8.3.7
Date: Mon, 02 Feb 2026 16:45:04 +0000
Message-ID: <470385.c3836416171@nixpkgs.nixlore.dev>
In-Reply-To: <470385@nixpkgs.nixlore.dev>
References: <470385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470385#issuecomment-3836416171
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470385-to-release-25.11 origin/release-25.11
cd .worktree/backport-470385-to-release-25.11
git switch --create backport-470385-to-release-25.11
git cherry-pick -x ab0b678bb6d6b564079108ff431e6fb01d1b492e
```
