From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: 2.11.4 -> 2.11.7
Date: Sun, 04 Oct 2026 13:14:30 +0000
Message-ID: <569183.c5980337276@nixpkgs.nixlore.dev>
In-Reply-To: <569183@nixpkgs.nixlore.dev>
References: <569183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569183#issuecomment-5980337276
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569183-to-release-26.05 origin/release-26.05
cd .worktree/backport-569183-to-release-26.05
git switch --create backport-569183-to-release-26.05
git cherry-pick -x 4d43d16e5d6184b7b8393d3c6c8e4782c070c1be d8cd5d645718e99d2071b4ef3286b95d01d3f3aa 3cab97006ce4e4860a59961ebcd92b39034040a2
```
