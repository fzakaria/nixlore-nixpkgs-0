From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nbxmpp: 7.1.0 -> 7.2.0
Date: Mon, 18 May 2026 04:27:12 +0000
Message-ID: <496265.c4474344496@nixpkgs.nixlore.dev>
In-Reply-To: <496265@nixpkgs.nixlore.dev>
References: <496265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496265#issuecomment-4474344496
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-496265-to-release-25.11 origin/release-25.11
cd .worktree/backport-496265-to-release-25.11
git switch --create backport-496265-to-release-25.11
git cherry-pick -x 5d63225acaffd65d9320f21ddd90a10f18117a78
```
