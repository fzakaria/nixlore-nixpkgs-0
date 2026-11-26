From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: 4.28.0 -> 4.30.0
Date: Thu, 26 Nov 2026 10:57:52 +0000
Message-ID: <593468.c7190074751@nixpkgs.nixlore.dev>
In-Reply-To: <593468@nixpkgs.nixlore.dev>
References: <593468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593468#issuecomment-7190074751
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-593468-to-release-26.05 origin/release-26.05
cd .worktree/backport-593468-to-release-26.05
git switch --create backport-593468-to-release-26.05
git cherry-pick -x 1dd92d1d36b9a6b778260b8f8065a7cf48e2cf2c
```
