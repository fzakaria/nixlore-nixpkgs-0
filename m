From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.locust: 2.46.3 -> 2.47.0
Date: Sun, 08 Nov 2026 21:43:35 +0000
Message-ID: <583033.c6727529293@nixpkgs.nixlore.dev>
In-Reply-To: <583033@nixpkgs.nixlore.dev>
References: <583033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583033#issuecomment-6727529293
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583033-to-release-26.05 origin/release-26.05
cd .worktree/backport-583033-to-release-26.05
git switch --create backport-583033-to-release-26.05
git cherry-pick -x 12708e5d55ead60a73a310b62f440e31b5ba909c
```
