From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 357.260812.1 -> 359.260904.0
Date: Wed, 16 Sep 2026 15:29:44 +0000
Message-ID: <558415.c5700072996@nixpkgs.nixlore.dev>
In-Reply-To: <558415@nixpkgs.nixlore.dev>
References: <558415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558415#issuecomment-5700072996
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558415-to-release-26.05 origin/release-26.05
cd .worktree/backport-558415-to-release-26.05
git switch --create backport-558415-to-release-26.05
git cherry-pick -x 3f8522bbcca32aa72e31b32cc0bbd0cf6f152dba
```
