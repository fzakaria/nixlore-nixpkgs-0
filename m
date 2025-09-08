From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] teleport_16: 16.5.13 -> 16.5.15; teleport_17: 17.5.4 -> 17.7.3; teleport_18: 18.1.1 -> 18.2.0
Date: Mon, 08 Sep 2025 20:00:05 +0000
Message-ID: <429196.c3267752313@nixpkgs.nixlore.dev>
In-Reply-To: <429196@nixpkgs.nixlore.dev>
References: <429196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429196#issuecomment-3267752313
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429196-to-release-25.05 origin/release-25.05
cd .worktree/backport-429196-to-release-25.05
git switch --create backport-429196-to-release-25.05
git cherry-pick -x 5fdc599923e1fbf57d6c023fe418945c4a3167e8 475e7fd75d2b2811365f800e031e2d25af33bbcc b2570e4cb3b54f7408bf3898cafedf7d42776966 2c32d077913a7b585b08249dec9c4626df9714f1 e171fab899c5237118128431aba6a262fe664a96 266a75ebbbe336cc4be4f68e06679096795ec272
```
