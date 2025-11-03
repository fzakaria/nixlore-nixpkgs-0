From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mat2: fix broken test
Date: Mon, 03 Nov 2025 17:46:54 +0000
Message-ID: <439328.c3481777904@nixpkgs.nixlore.dev>
In-Reply-To: <439328@nixpkgs.nixlore.dev>
References: <439328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439328#issuecomment-3481777904
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-439328-to-release-25.05 origin/release-25.05
cd .worktree/backport-439328-to-release-25.05
git switch --create backport-439328-to-release-25.05
git cherry-pick -x 16dfcab9b6191f7984da06762474c79e8cbf42fb
```
