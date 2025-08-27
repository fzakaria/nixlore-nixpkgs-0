From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 2.240 -> 2.243
Date: Wed, 27 Aug 2025 14:19:02 +0000
Message-ID: <437284.c3228405040@nixpkgs.nixlore.dev>
In-Reply-To: <437284@nixpkgs.nixlore.dev>
References: <437284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437284#issuecomment-3228405040
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437284-to-release-25.05 origin/release-25.05
cd .worktree/backport-437284-to-release-25.05
git switch --create backport-437284-to-release-25.05
git cherry-pick -x 5aa6d13b350a6a4066ff3ec68891225eb9be39b9
```
