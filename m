From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbvfiod: 0.2.0 -> 0.3.0
Date: Wed, 16 Sep 2026 06:52:39 +0000
Message-ID: <563757.c5693296247@nixpkgs.nixlore.dev>
In-Reply-To: <563757@nixpkgs.nixlore.dev>
References: <563757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563757#issuecomment-5693296247
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-563757-to-release-26.05 origin/release-26.05
cd .worktree/backport-563757-to-release-26.05
git switch --create backport-563757-to-release-26.05
git cherry-pick -x 4f0ae3f517111024ebaedd4cd85535772466c379
```
