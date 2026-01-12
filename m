From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnuradio: lndir to $man properly
Date: Mon, 12 Jan 2026 12:37:49 +0000
Message-ID: <479311.c3738356952@nixpkgs.nixlore.dev>
In-Reply-To: <479311@nixpkgs.nixlore.dev>
References: <479311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479311#issuecomment-3738356952
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479311-to-release-25.11 origin/release-25.11
cd .worktree/backport-479311-to-release-25.11
git switch --create backport-479311-to-release-25.11
git cherry-pick -x fcbf7589155a81382d759ba2c9d984001855ebb7 7dc2d2b587e06d19290a0f0cac35374dac443256 d05914593c88562b20e90ec35614eca21bd214a8
```
