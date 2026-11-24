From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: 25.0.3-b508.4 -> 25.0.5.1-b635.102
Date: Tue, 24 Nov 2026 18:42:06 +0000
Message-ID: <574181.c7141027011@nixpkgs.nixlore.dev>
In-Reply-To: <574181@nixpkgs.nixlore.dev>
References: <574181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574181#issuecomment-7141027011
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574181-to-release-26.05 origin/release-26.05
cd .worktree/backport-574181-to-release-26.05
git switch --create backport-574181-to-release-26.05
git cherry-pick -x fc1d67a80344192dba514146383a1bb69f4d6381
```
