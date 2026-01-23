From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpstan: 2.1.32 -> 2.1.34, switch to PHAR distribution, move to pkgs/by-name
Date: Fri, 23 Jan 2026 09:02:38 +0000
Message-ID: <481752.c3789158401@nixpkgs.nixlore.dev>
In-Reply-To: <481752@nixpkgs.nixlore.dev>
References: <481752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481752#issuecomment-3789158401
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481752-to-release-25.11 origin/release-25.11
cd .worktree/backport-481752-to-release-25.11
git switch --create backport-481752-to-release-25.11
git cherry-pick -x 6e09f075ebbe2d793c09837cd40796efb62c8cc3
```
