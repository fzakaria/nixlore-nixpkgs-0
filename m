From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: 1.3.0 -> 1.4.0
Date: Fri, 27 Mar 2026 04:55:39 +0000
Message-ID: <503902.c4140188088@nixpkgs.nixlore.dev>
In-Reply-To: <503902@nixpkgs.nixlore.dev>
References: <503902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503902#issuecomment-4140188088
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503902-to-release-25.11 origin/release-25.11
cd .worktree/backport-503902-to-release-25.11
git switch --create backport-503902-to-release-25.11
git cherry-pick -x 49d4ac1ed7d8a5740018f7eaa4ab9e1b1d5fa93d 2c08516a887503f758fc7d474abc42ba19a3b684
```
