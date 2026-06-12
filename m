From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reframe: 1.15.2 -> 1.16.0
Date: Fri, 12 Jun 2026 19:20:20 +0000
Message-ID: <531091.c4694506498@nixpkgs.nixlore.dev>
In-Reply-To: <531091@nixpkgs.nixlore.dev>
References: <531091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531091#issuecomment-4694506498
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-531091-to-release-26.05 origin/release-26.05
cd .worktree/backport-531091-to-release-26.05
git switch --create backport-531091-to-release-26.05
git cherry-pick -x 1aa2077de9d7c4d1558fb88b292a00e8ed469586
```
