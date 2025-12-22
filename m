From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splayer: 3.0.0-beta.6 -> 3.0.0-beta.7
Date: Mon, 22 Dec 2025 09:31:10 +0000
Message-ID: <471634.c3681214890@nixpkgs.nixlore.dev>
In-Reply-To: <471634@nixpkgs.nixlore.dev>
References: <471634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471634#issuecomment-3681214890
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471634-to-release-25.11 origin/release-25.11
cd .worktree/backport-471634-to-release-25.11
git switch --create backport-471634-to-release-25.11
git cherry-pick -x 41fecd92af72ed0f86987dbfd0332107873ceafe
```
