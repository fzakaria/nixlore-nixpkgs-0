From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.stdenv: use system from stdenv.{build,host}Platform
Date: Sun, 05 Oct 2025 01:33:04 +0000
Message-ID: <447555.c3368659597@nixpkgs.nixlore.dev>
In-Reply-To: <447555@nixpkgs.nixlore.dev>
References: <447555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447555#issuecomment-3368659597
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-447555-to-release-25.05 origin/release-25.05
cd .worktree/backport-447555-to-release-25.05
git switch --create backport-447555-to-release-25.05
git cherry-pick -x d9dbfc0a6c022ec717075b3ee33fbba528cb9bac
```
