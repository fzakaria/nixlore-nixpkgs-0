From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdownloader: 3.22.0 -> 4.0.1, electron_41 -> electron_43
Date: Thu, 27 Aug 2026 13:52:19 +0000
Message-ID: <555148.c5440130723@nixpkgs.nixlore.dev>
In-Reply-To: <555148@nixpkgs.nixlore.dev>
References: <555148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555148#issuecomment-5440130723
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555148-to-release-26.05 origin/release-26.05
cd .worktree/backport-555148-to-release-26.05
git switch --create backport-555148-to-release-26.05
git cherry-pick -x 23484004f128eecf7a0a27e2414e7665de348dc6
```
