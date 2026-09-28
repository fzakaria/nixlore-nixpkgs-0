From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.165.0 -> 0.166.0
Date: Mon, 28 Sep 2026 00:58:57 +0000
Message-ID: <562382.c5861482885@nixpkgs.nixlore.dev>
In-Reply-To: <562382@nixpkgs.nixlore.dev>
References: <562382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562382#issuecomment-5861482885
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-562382-to-release-26.05 origin/release-26.05
cd .worktree/backport-562382-to-release-26.05
git switch --create backport-562382-to-release-26.05
git cherry-pick -x 2aaad40284de035b66973164ac212b8cfaeab9a6
```
