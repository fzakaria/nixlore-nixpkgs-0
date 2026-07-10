From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: 1.2.1 -> 1.7.0
Date: Fri, 10 Jul 2026 23:03:42 +0000
Message-ID: <530725.c4940221433@nixpkgs.nixlore.dev>
In-Reply-To: <530725@nixpkgs.nixlore.dev>
References: <530725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530725#issuecomment-4940221433
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-530725-to-release-26.05 origin/release-26.05
cd .worktree/backport-530725-to-release-26.05
git switch --create backport-530725-to-release-26.05
git cherry-pick -x 7ca8f6a31d4c58d3202d7112557848af81f5917d
```
