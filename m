From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress_6_8: 6.8.7 -> 6.8.8, wordpress_6_9: 6.9.6 -> 6.9.7, wordpress_7_0: 7.0.3 -> 7.0.4
Date: Thu, 13 Aug 2026 12:10:12 +0000
Message-ID: <551923.c5280206632@nixpkgs.nixlore.dev>
In-Reply-To: <551923@nixpkgs.nixlore.dev>
References: <551923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551923#issuecomment-5280206632
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551923-to-release-26.05 origin/release-26.05
cd .worktree/backport-551923-to-release-26.05
git switch --create backport-551923-to-release-26.05
git cherry-pick -x 0d7539270d1e871971ece3fefbc3b238dc238f47 06d392613a73c838f1dbde8e59aa4a7a6e5a16d9 3fcbe0d2796a3b4dce83163373edb9ee54b5f2f1
```
