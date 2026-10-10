From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: 26.2.1 -> 26.2.2
Date: Sat, 10 Oct 2026 15:53:28 +0000
Message-ID: <572439.c6099356044@nixpkgs.nixlore.dev>
In-Reply-To: <572439@nixpkgs.nixlore.dev>
References: <572439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572439#issuecomment-6099356044
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-572439-to-release-26.05 origin/release-26.05
cd .worktree/backport-572439-to-release-26.05
git switch --create backport-572439-to-release-26.05
git cherry-pick -x 9b8ab86e725222163ff986459ae944c3f4b74402
```
