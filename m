From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgvector: 0.8.5 -> 0.8.6
Date: Wed, 05 Aug 2026 01:04:46 +0000
Message-ID: <548044.c5186336698@nixpkgs.nixlore.dev>
In-Reply-To: <548044@nixpkgs.nixlore.dev>
References: <548044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548044#issuecomment-5186336698
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-548044-to-release-26.05 origin/release-26.05
cd .worktree/backport-548044-to-release-26.05
git switch --create backport-548044-to-release-26.05
git cherry-pick -x daca5fbb5a792ffa9fcab940f265bb88344ab8cf
```
