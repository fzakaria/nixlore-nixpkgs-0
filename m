From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-{agent,cli,server}: 3.17.0 -> 3.18.0
Date: Sat, 29 Aug 2026 15:42:28 +0000
Message-ID: <557181.c5463321417@nixpkgs.nixlore.dev>
In-Reply-To: <557181@nixpkgs.nixlore.dev>
References: <557181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557181#issuecomment-5463321417
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-557181-to-release-26.05 origin/release-26.05
cd .worktree/backport-557181-to-release-26.05
git switch --create backport-557181-to-release-26.05
git cherry-pick -x 16d51d89e62abdf1df48cf425426ba1459866b75
```
