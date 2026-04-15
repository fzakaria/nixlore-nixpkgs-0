From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xorg-server: 21.1.21 -> 21.1.22
Date: Wed, 15 Apr 2026 12:17:25 +0000
Message-ID: <510184.c4251905687@nixpkgs.nixlore.dev>
In-Reply-To: <510184@nixpkgs.nixlore.dev>
References: <510184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510184#issuecomment-4251905687
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-510184-to-release-25.11 origin/release-25.11
cd .worktree/backport-510184-to-release-25.11
git switch --create backport-510184-to-release-25.11
git cherry-pick -x db5b5e2bc42acb00ec341e42cfbca9d2865bb78b 4e3541d101059e19f1a5353150c64bf5adcad524 c652ef26f95558ca47ddcd56f1662897b8087d00
```
