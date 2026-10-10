From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2026-09-18 -> 0-unstable-2026-10-06
Date: Sat, 10 Oct 2026 07:22:22 +0000
Message-ID: <570851.c6095077167@nixpkgs.nixlore.dev>
In-Reply-To: <570851@nixpkgs.nixlore.dev>
References: <570851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570851#issuecomment-6095077167
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-570851-to-release-26.05 origin/release-26.05
cd .worktree/backport-570851-to-release-26.05
git switch --create backport-570851-to-release-26.05
git cherry-pick -x b233a793c9993418551694f6d609c219c3873038
```
