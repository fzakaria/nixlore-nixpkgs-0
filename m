From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-tool-tui: 0.8.4 -> 0.8.5
Date: Mon, 03 Aug 2026 09:20:12 +0000
Message-ID: <548630.c5164523252@nixpkgs.nixlore.dev>
In-Reply-To: <548630@nixpkgs.nixlore.dev>
References: <548630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548630#issuecomment-5164523252
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-548630-to-release-26.05 origin/release-26.05
cd .worktree/backport-548630-to-release-26.05
git switch --create backport-548630-to-release-26.05
git cherry-pick -x 2fd6ef722d752a17b90f740a2ea3a31f1f4ca7d1
```
