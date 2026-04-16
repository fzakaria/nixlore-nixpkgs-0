From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.9.5 -> 2.9.7
Date: Thu, 16 Apr 2026 15:16:57 +0000
Message-ID: <510388.c4261211989@nixpkgs.nixlore.dev>
In-Reply-To: <510388@nixpkgs.nixlore.dev>
References: <510388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510388#issuecomment-4261211989
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-510388-to-release-25.11 origin/release-25.11
cd .worktree/backport-510388-to-release-25.11
git switch --create backport-510388-to-release-25.11
git cherry-pick -x 63f86d3f16d806480c911de11cdb94d10ef25361
```
