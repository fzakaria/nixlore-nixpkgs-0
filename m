From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: 14.5.8 -> 15.0
Date: Thu, 30 Oct 2025 14:25:03 +0000
Message-ID: <456901.c3468295903@nixpkgs.nixlore.dev>
In-Reply-To: <456901@nixpkgs.nixlore.dev>
References: <456901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456901#issuecomment-3468295903
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456901-to-release-25.05 origin/release-25.05
cd .worktree/backport-456901-to-release-25.05
git switch --create backport-456901-to-release-25.05
git cherry-pick -x 739a492e55476adb2319333e4c9e24630ee00025
```
