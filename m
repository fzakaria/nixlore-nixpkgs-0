From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] build(deps): bump peter-evans/create-pull-request from 7.0.11 to 8.0.0
Date: Tue, 16 Dec 2025 18:19:06 +0000
Message-ID: <471415.c3661825186@nixpkgs.nixlore.dev>
In-Reply-To: <471415@nixpkgs.nixlore.dev>
References: <471415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471415#issuecomment-3661825186
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-471415-to-release-25.05 origin/release-25.05
cd .worktree/backport-471415-to-release-25.05
git switch --create backport-471415-to-release-25.05
git cherry-pick -x 2b2cedc0153cd3aacc92af8e007372cd8bae5f77
```
