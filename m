From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: 1.2.2 -> 1.2.3
Date: Fri, 01 Aug 2025 11:19:47 +0000
Message-ID: <429964.c3144227258@nixpkgs.nixlore.dev>
In-Reply-To: <429964@nixpkgs.nixlore.dev>
References: <429964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429964#issuecomment-3144227258
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429964-to-release-25.05 origin/release-25.05
cd .worktree/backport-429964-to-release-25.05
git switch --create backport-429964-to-release-25.05
git cherry-pick -x 12e1a345a4a2d97472c35dae5889ca036c58d8b9
```
