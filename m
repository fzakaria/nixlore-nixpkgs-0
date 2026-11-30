From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome-unwrapped: 0.64.2 -> 0.65.0
Date: Mon, 30 Nov 2026 15:33:36 +0000
Message-ID: <595491.c7283194969@nixpkgs.nixlore.dev>
In-Reply-To: <595491@nixpkgs.nixlore.dev>
References: <595491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595491#issuecomment-7283194969
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-595491-to-release-26.05 origin/release-26.05
cd .worktree/backport-595491-to-release-26.05
git switch --create backport-595491-to-release-26.05
git cherry-pick -x 3a83b37531bd6086fa7fcc951815dc93ad5b418f
```
