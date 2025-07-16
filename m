From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Agda: set `mainProgram`
Date: Wed, 16 Jul 2025 17:28:28 +0000
Message-ID: <425829.c3079564990@nixpkgs.nixlore.dev>
In-Reply-To: <425829@nixpkgs.nixlore.dev>
References: <425829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425829#issuecomment-3079564990
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425829-to-release-25.05 origin/release-25.05
cd .worktree/backport-425829-to-release-25.05
git switch --create backport-425829-to-release-25.05
git cherry-pick -x 30cee69bb9ccfb280a9edafbb39b7eef713de47b
```
