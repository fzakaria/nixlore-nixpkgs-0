From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microsoft-edge, msedgedriver: refactor, add darwin support
Date: Mon, 28 Sep 2026 20:53:46 +0000
Message-ID: <565662.c5878335068@nixpkgs.nixlore.dev>
In-Reply-To: <565662@nixpkgs.nixlore.dev>
References: <565662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565662#issuecomment-5878335068
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-565662-to-release-26.05 origin/release-26.05
cd .worktree/backport-565662-to-release-26.05
git switch --create backport-565662-to-release-26.05
git cherry-pick -x 670ddeed256bb41757d5d670e84891c95076c36d 143592c313044d9a1fa97828982aa573b4849579
```
