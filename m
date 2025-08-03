From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cjdns: 21.4 -> 22.1
Date: Sun, 03 Aug 2025 12:53:26 +0000
Message-ID: <426168.c3148404782@nixpkgs.nixlore.dev>
In-Reply-To: <426168@nixpkgs.nixlore.dev>
References: <426168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426168#issuecomment-3148404782
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426168-to-release-25.05 origin/release-25.05
cd .worktree/backport-426168-to-release-25.05
git switch --create backport-426168-to-release-25.05
git cherry-pick -x 15e8c2a2f2d222a50c23f9fdfcea5ca27637bba1 7476494b3b16a4861035ef4a876d47050b7f1505 0639f762d9ddff0032975235dff17f89a2a17006 4b5c5664cc66ff707cb09431d00ad528cc85950f ac71292aa1deb1df1914029f45b1321d647da21a 72626fff03ab539951e0f0855acac2cad232c477
```
