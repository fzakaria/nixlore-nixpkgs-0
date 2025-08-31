From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typora: 1.10.8 -> 1.11.5
Date: Sun, 31 Aug 2025 22:22:13 +0000
Message-ID: <437664.c3240454422@nixpkgs.nixlore.dev>
In-Reply-To: <437664@nixpkgs.nixlore.dev>
References: <437664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437664#issuecomment-3240454422
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437664-to-release-25.05 origin/release-25.05
cd .worktree/backport-437664-to-release-25.05
git switch --create backport-437664-to-release-25.05
git cherry-pick -x 52253dea447ce5f73d55f367b53b1fb4727c35a8
```
