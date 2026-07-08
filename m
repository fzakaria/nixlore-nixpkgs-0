From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: 1.4.11 -> 1.4.13
Date: Wed, 08 Jul 2026 21:48:13 +0000
Message-ID: <539635.c4919511805@nixpkgs.nixlore.dev>
In-Reply-To: <539635@nixpkgs.nixlore.dev>
References: <539635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539635#issuecomment-4919511805
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539635-to-release-26.05 origin/release-26.05
cd .worktree/backport-539635-to-release-26.05
git switch --create backport-539635-to-release-26.05
git cherry-pick -x 631ffeb72bcb74ccdc9892e2ae447864d3b8148c
```
