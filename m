From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_26: 26.10.0 -> 26.11.0
Date: Wed, 07 Oct 2026 15:26:12 +0000
Message-ID: <571349.c6041059395@nixpkgs.nixlore.dev>
In-Reply-To: <571349@nixpkgs.nixlore.dev>
References: <571349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571349#issuecomment-6041059395
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-571349-to-release-26.05 origin/release-26.05
cd .worktree/backport-571349-to-release-26.05
git switch --create backport-571349-to-release-26.05
git cherry-pick -x 2ce5dd7396e46ebed08c909d416091a04faf1c48
```
