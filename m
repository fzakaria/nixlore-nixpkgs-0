From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 1.0.159 -> 1.0.160
Date: Thu, 01 Oct 2026 21:03:30 +0000
Message-ID: <568972.c5940502319@nixpkgs.nixlore.dev>
In-Reply-To: <568972@nixpkgs.nixlore.dev>
References: <568972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568972#issuecomment-5940502319
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-568972-to-release-26.05 origin/release-26.05
cd .worktree/backport-568972-to-release-26.05
git switch --create backport-568972-to-release-26.05
git cherry-pick -x 629f574ab534219b893aa5471fa796659d4ca19d
```
