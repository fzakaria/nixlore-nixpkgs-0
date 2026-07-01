From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypilot: patch CVE-2026-13482
Date: Wed, 01 Jul 2026 18:55:51 +0000
Message-ID: <537116.c4859116245@nixpkgs.nixlore.dev>
In-Reply-To: <537116@nixpkgs.nixlore.dev>
References: <537116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537116#issuecomment-4859116245
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537116-to-release-26.05 origin/release-26.05
cd .worktree/backport-537116-to-release-26.05
git switch --create backport-537116-to-release-26.05
git cherry-pick -x c7d40d39db98d15348374c3bb3c7a89ca9308e2d
```
