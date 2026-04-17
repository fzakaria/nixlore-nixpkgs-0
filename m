From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Fix string conversion for http and https ports
Date: Fri, 17 Apr 2026 13:11:34 +0000
Message-ID: <507283.c4268256954@nixpkgs.nixlore.dev>
In-Reply-To: <507283@nixpkgs.nixlore.dev>
References: <507283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507283#issuecomment-4268256954
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507283-to-release-25.11 origin/release-25.11
cd .worktree/backport-507283-to-release-25.11
git switch --create backport-507283-to-release-25.11
git cherry-pick -x e1fbaa4490c79c0358b42088fe62b783d8885753
```
