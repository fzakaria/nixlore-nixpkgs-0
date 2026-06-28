From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns: 5.1.1 -> 5.1.2
Date: Sun, 28 Jun 2026 02:03:56 +0000
Message-ID: <535247.c4824080987@nixpkgs.nixlore.dev>
In-Reply-To: <535247@nixpkgs.nixlore.dev>
References: <535247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535247#issuecomment-4824080987
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535247-to-release-26.05 origin/release-26.05
cd .worktree/backport-535247-to-release-26.05
git switch --create backport-535247-to-release-26.05
git cherry-pick -x 2659effcbfe8921c29d233ab53677ec6ac6afe30
```
