From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dprint: use system zstd, enable __structuredAttrs
Date: Thu, 22 Oct 2026 00:41:33 +0000
Message-ID: <571230.c6329842912@nixpkgs.nixlore.dev>
In-Reply-To: <571230@nixpkgs.nixlore.dev>
References: <571230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571230#issuecomment-6329842912
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-571230-to-release-26.05 origin/release-26.05
cd .worktree/backport-571230-to-release-26.05
git switch --create backport-571230-to-release-26.05
git cherry-pick -x da1fb1a325b2b01fb91cc8ef6f89251dd9c85ad8 6a64e1248d55ea8cb4c692adbb61f5c29a67983d
```
