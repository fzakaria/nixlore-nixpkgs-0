From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook-desktop: 26.11.26 -> 26.12.2
Date: Mon, 07 Dec 2026 13:48:07 +0000
Message-ID: <598594.c7484043115@nixpkgs.nixlore.dev>
In-Reply-To: <598594@nixpkgs.nixlore.dev>
References: <598594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598594#issuecomment-7484043115
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-598594-to-release-26.11 origin/release-26.11
cd .worktree/backport-598594-to-release-26.11
git switch --create backport-598594-to-release-26.11
git cherry-pick -x 13aec1de11980352910d66190e9ae4b929a4fc53
```
