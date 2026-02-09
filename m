From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: 2.58.0 -> 2.59.0
Date: Mon, 09 Feb 2026 21:55:55 +0000
Message-ID: <488555.c3874076164@nixpkgs.nixlore.dev>
In-Reply-To: <488555@nixpkgs.nixlore.dev>
References: <488555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488555#issuecomment-3874076164
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-488555-to-release-25.11 origin/release-25.11
cd .worktree/backport-488555-to-release-25.11
git switch --create backport-488555-to-release-25.11
git cherry-pick -x fa2ecf9b34ae0cedfa66832e609c3d64a0c2277d
```
