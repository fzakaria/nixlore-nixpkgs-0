From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-satellite: 0.8.0 -> 0.8.1
Date: Wed, 11 Mar 2026 23:24:54 +0000
Message-ID: <491404.c4042868226@nixpkgs.nixlore.dev>
In-Reply-To: <491404@nixpkgs.nixlore.dev>
References: <491404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491404#issuecomment-4042868226
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491404-to-release-25.11 origin/release-25.11
cd .worktree/backport-491404-to-release-25.11
git switch --create backport-491404-to-release-25.11
git cherry-pick -x edfd59b795cd752c36d2dae60870cffcd23d3fb1
```
