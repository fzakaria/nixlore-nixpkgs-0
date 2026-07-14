From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flytectl.tests: fix the eval
Date: Tue, 14 Jul 2026 07:16:13 +0000
Message-ID: <541102.c4966381656@nixpkgs.nixlore.dev>
In-Reply-To: <541102@nixpkgs.nixlore.dev>
References: <541102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541102#issuecomment-4966381656
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541102-to-release-26.05 origin/release-26.05
cd .worktree/backport-541102-to-release-26.05
git switch --create backport-541102-to-release-26.05
git cherry-pick -x fd141a2647a7d0e8506c15b45b61a4af6f96a1ec
```
