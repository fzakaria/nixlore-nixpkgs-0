From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: 26.2 -> 26.2.1
Date: Sat, 14 Feb 2026 21:36:36 +0000
Message-ID: <489623.c3902563043@nixpkgs.nixlore.dev>
In-Reply-To: <489623@nixpkgs.nixlore.dev>
References: <489623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489623#issuecomment-3902563043
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489623-to-release-25.11 origin/release-25.11
cd .worktree/backport-489623-to-release-25.11
git switch --create backport-489623-to-release-25.11
git cherry-pick -x 2868cdcdbc171074ecf2bcf5b1af4c44e25cbeb9
```
