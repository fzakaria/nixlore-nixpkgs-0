From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.gnupg: 1.5.3 -> 1.5.4 and fix build
Date: Thu, 04 Sep 2025 05:45:35 +0000
Message-ID: <437418.c3251996627@nixpkgs.nixlore.dev>
In-Reply-To: <437418@nixpkgs.nixlore.dev>
References: <437418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437418#issuecomment-3251996627
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437418-to-release-25.05 origin/release-25.05
cd .worktree/backport-437418-to-release-25.05
git switch --create backport-437418-to-release-25.05
git cherry-pick -x 2227358346a84dda52c6776dd358c1bb0f579d9b e0b493ef387a8ac6923571860ff03b399c61fd83
```
