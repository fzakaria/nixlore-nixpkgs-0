From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix Tree-Sitter WASM loading
Date: Thu, 10 Sep 2026 08:10:25 +0000
Message-ID: <560218.c5615315072@nixpkgs.nixlore.dev>
In-Reply-To: <560218@nixpkgs.nixlore.dev>
References: <560218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560218#issuecomment-5615315072
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-560218-to-release-26.05 origin/release-26.05
cd .worktree/backport-560218-to-release-26.05
git switch --create backport-560218-to-release-26.05
git cherry-pick -x 0f47f225fcd9f297be65436afbf94efdfeb60ab9
```
