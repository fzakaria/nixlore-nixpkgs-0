From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: replace reimplemented helpers with existing lib functions
Date: Wed, 30 Sep 2026 12:23:21 +0000
Message-ID: <564688.c5911225001@nixpkgs.nixlore.dev>
In-Reply-To: <564688@nixpkgs.nixlore.dev>
References: <564688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564688#issuecomment-5911225001
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564688-to-release-26.05 origin/release-26.05
cd .worktree/backport-564688-to-release-26.05
git switch --create backport-564688-to-release-26.05
git cherry-pick -x 63bb1ff4fd86d1b643e9b52973642a00e50f2d5e d3f13e3324ed0f9be94d95b1a6dc0063553f8f00 6a074f8114306787fa1a8fc1542fc409720967a9 e4b9267fa1dc6f0b0a8483c3fe63731cca337915 5fd0bc107ed306d6a0e1b20803512ca03e85f31a d2ac1309ecdca27a88e5fb65b9d8c4d9e24360c3 350649f1a1978abe9e9b7e315782f282d5d497a7 4fcbf7a99d0a1c04369072b84f1c87fa758e1620 04648a05e703633b4c1e222058616627c77de0ea cc4c84c2fc5aca310b79150d1ab95e8c96ef4212 58928e217300a1483b6a1217cd294f74b3d12e96 7d304367f40802b2c04847b7694ddba18cfe5845 80de0d3c2856e6d384afa1b7857531ce14c49741 c8e25ed8a296293a7ed673852f75c186644a46e4 9fb25435038eccfccc3da3eef4147239b7568539 e5ccacd0f5fb6338f743a29e84a07ae256cd110b edb1620b2b1f81805f5d9d435f4cc2e849098fee 7dffed1ecb280b27c68271fef3ddea3262e65c38 6fd76491e32697670f878e6158cc800e39c6d5d5
```
