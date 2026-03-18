From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pocket-id: fix force close on shutdown
Date: Wed, 18 Mar 2026 14:08:07 +0000
Message-ID: <500997.c4082850907@nixpkgs.nixlore.dev>
In-Reply-To: <500997@nixpkgs.nixlore.dev>
References: <500997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500997#issuecomment-4082850907
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-500997-to-release-25.11 origin/release-25.11
cd .worktree/backport-500997-to-release-25.11
git switch --create backport-500997-to-release-25.11
git cherry-pick -x d36ca2b8398cf420c5343824764e463ff3da4fa6
```
