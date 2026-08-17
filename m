From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 19.0.4 -> 19.2.2
Date: Mon, 17 Aug 2026 08:45:14 +0000
Message-ID: <547674.c5313815669@nixpkgs.nixlore.dev>
In-Reply-To: <547674@nixpkgs.nixlore.dev>
References: <547674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547674#issuecomment-5313815669
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547674-to-release-26.05 origin/release-26.05
cd .worktree/backport-547674-to-release-26.05
git switch --create backport-547674-to-release-26.05
git cherry-pick -x 3551d0f06369d1ad70e43956fd6933428bb65994 897899460a8811ed34b868e368694fb2c31e7e35 52de0c604fda338ac2bf44f161fe580b87021b2b
```
