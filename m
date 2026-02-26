From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic{,-unwrapped}: 2.20.0 -> 2.20.1; heroic-unwrapped.legendary: 0.20.41 -> 0.20.42
Date: Thu, 26 Feb 2026 22:48:26 +0000
Message-ID: <494488.c3969688479@nixpkgs.nixlore.dev>
In-Reply-To: <494488@nixpkgs.nixlore.dev>
References: <494488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494488#issuecomment-3969688479
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-494488-to-release-25.11 origin/release-25.11
cd .worktree/backport-494488-to-release-25.11
git switch --create backport-494488-to-release-25.11
git cherry-pick -x e7f4963431771e69f03f1389108f7b8d761f224a d2c72153ccd47295112aa03a9bee98c22bec7921
```
