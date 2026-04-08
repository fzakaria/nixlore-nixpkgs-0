From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 18.9.3 -> 18.10.1
Date: Wed, 08 Apr 2026 13:05:58 +0000
Message-ID: <505451.c4206438619@nixpkgs.nixlore.dev>
In-Reply-To: <505451@nixpkgs.nixlore.dev>
References: <505451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505451#issuecomment-4206438619
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505451-to-release-25.11 origin/release-25.11
cd .worktree/backport-505451-to-release-25.11
git switch --create backport-505451-to-release-25.11
git cherry-pick -x 282ac9efad6f97420ec2485daa9770c96eb3e56a
```
