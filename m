From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 6.1.0 -> 6.1.2
Date: Thu, 19 Mar 2026 20:28:23 +0000
Message-ID: <501314.c4093103154@nixpkgs.nixlore.dev>
In-Reply-To: <501314@nixpkgs.nixlore.dev>
References: <501314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501314#issuecomment-4093103154
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501314-to-release-25.11 origin/release-25.11
cd .worktree/backport-501314-to-release-25.11
git switch --create backport-501314-to-release-25.11
git cherry-pick -x 7ef52fcfab62607f711d2a7cecc4e8d3a0db91b7
```
