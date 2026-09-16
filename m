From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_4_0: 4.0.6 -> 4.0.7
Date: Wed, 16 Sep 2026 06:28:33 +0000
Message-ID: <563399.c5693052571@nixpkgs.nixlore.dev>
In-Reply-To: <563399@nixpkgs.nixlore.dev>
References: <563399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563399#issuecomment-5693052571
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-563399-to-release-26.05 origin/release-26.05
cd .worktree/backport-563399-to-release-26.05
git switch --create backport-563399-to-release-26.05
git cherry-pick -x 588b7f927a51848e0119ec2a5b43830d98d97082
```
