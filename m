From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-update: update links after move to NixOS org
Date: Fri, 02 Oct 2026 11:53:41 +0000
Message-ID: <569279.c5951799567@nixpkgs.nixlore.dev>
In-Reply-To: <569279@nixpkgs.nixlore.dev>
References: <569279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569279#issuecomment-5951799567
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569279-to-release-26.05 origin/release-26.05
cd .worktree/backport-569279-to-release-26.05
git switch --create backport-569279-to-release-26.05
git cherry-pick -x bf338732f2642ac90930837450941af2df32f219
```
