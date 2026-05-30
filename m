From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflogs: 9.3.17 -> 9.3.61
Date: Sat, 30 May 2026 21:20:13 +0000
Message-ID: <525748.c4584881380@nixpkgs.nixlore.dev>
In-Reply-To: <525748@nixpkgs.nixlore.dev>
References: <525748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525748#issuecomment-4584881380
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-525748-to-release-25.11 origin/release-25.11
cd .worktree/backport-525748-to-release-25.11
git switch --create backport-525748-to-release-25.11
git cherry-pick -x 3b4b79b2c195965ad644e826e25143b6fef42dd9
```
