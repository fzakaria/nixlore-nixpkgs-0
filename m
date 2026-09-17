From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-browser: 0.37.1 -> 0.38.1
Date: Thu, 17 Sep 2026 22:26:41 +0000
Message-ID: <564284.c5722057214@nixpkgs.nixlore.dev>
In-Reply-To: <564284@nixpkgs.nixlore.dev>
References: <564284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564284#issuecomment-5722057214
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564284-to-release-26.05 origin/release-26.05
cd .worktree/backport-564284-to-release-26.05
git switch --create backport-564284-to-release-26.05
git cherry-pick -x cbd6d61ff2fc200012d0f4539a7ca7641ad06f7b
```
