From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/hardened/patches/6.12: v6.12.41-hardened1 -> v6.12.43-hardened1
Date: Sun, 31 Aug 2025 20:29:23 +0000
Message-ID: <438964.c3240392235@nixpkgs.nixlore.dev>
In-Reply-To: <438964@nixpkgs.nixlore.dev>
References: <438964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438964#issuecomment-3240392235
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-438964-to-release-25.05 origin/release-25.05
cd .worktree/backport-438964-to-release-25.05
git switch --create backport-438964-to-release-25.05
git cherry-pick -x 64005cd8f29795220e266588e59fe9b2dc3f787f
```
