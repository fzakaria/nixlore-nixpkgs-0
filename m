From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.99.2 -> 4.99.3
Date: Thu, 14 May 2026 18:28:38 +0000
Message-ID: <519615.c4453568769@nixpkgs.nixlore.dev>
In-Reply-To: <519615@nixpkgs.nixlore.dev>
References: <519615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519615#issuecomment-4453568769
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519615-to-release-25.11 origin/release-25.11
cd .worktree/backport-519615-to-release-25.11
git switch --create backport-519615-to-release-25.11
git cherry-pick -x e2c94c46d5fcd6ef14083b8172bbf169e24b41ce
```
