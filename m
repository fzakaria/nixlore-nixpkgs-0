From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ffmpy: 0.6.1 -> 0.6.2
Date: Wed, 08 Oct 2025 10:07:19 +0000
Message-ID: <449787.c3380782102@nixpkgs.nixlore.dev>
In-Reply-To: <449787@nixpkgs.nixlore.dev>
References: <449787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449787#issuecomment-3380782102
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449787-to-release-25.05 origin/release-25.05
cd .worktree/backport-449787-to-release-25.05
git switch --create backport-449787-to-release-25.05
git cherry-pick -x 7bd8c6255b16ca967056e55010a76af558ab0cbd
```
