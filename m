From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty{,-bin}: 1.1.3 -> 1.2.0
Date: Tue, 16 Sep 2025 11:24:59 +0000
Message-ID: <443221.c3297993255@nixpkgs.nixlore.dev>
In-Reply-To: <443221@nixpkgs.nixlore.dev>
References: <443221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443221#issuecomment-3297993255
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-443221-to-release-25.05 origin/release-25.05
cd .worktree/backport-443221-to-release-25.05
git switch --create backport-443221-to-release-25.05
git cherry-pick -x 539a8b7cd027b667fd01ec763dff2fbb1d585908 b3fd043d72839a569a085784e03e332fcd222358
```
