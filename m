From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.langgraph*: fixes
Date: Mon, 09 Mar 2026 00:18:05 +0000
Message-ID: <497668.c4020347517@nixpkgs.nixlore.dev>
In-Reply-To: <497668@nixpkgs.nixlore.dev>
References: <497668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497668#issuecomment-4020347517
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497668-to-release-25.11 origin/release-25.11
cd .worktree/backport-497668-to-release-25.11
git switch --create backport-497668-to-release-25.11
git cherry-pick -x 3103baf3889472c75c0001cfd6e0fc3c44c1d764 6fa2cae3de9871cfa6ce8927eb6068033847402d 8b0c8651f446efabf9bc19240572d86636369ddb 79add0eed15a729c73b61c820e2fa7c7631b0f8f 0679e6989e9d8c5ddc4fb5075be59ea2feeab2d5 1c5d66039614b156c524a1697f8f05a68e6952cc
```
