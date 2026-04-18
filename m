From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] dotnet: april 2026 releases
Date: Sat, 18 Apr 2026 12:47:08 +0000
Message-ID: <504538.c4273687871@nixpkgs.nixlore.dev>
In-Reply-To: <504538@nixpkgs.nixlore.dev>
References: <504538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504538#issuecomment-4273687871
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504538-to-release-25.11 origin/release-25.11
cd .worktree/backport-504538-to-release-25.11
git switch --create backport-504538-to-release-25.11
git cherry-pick -x 4eee53690d3e6759d999426ee3de983ae462e4d9 3676eaa626fdc813216563efa40d67b75407da3e 3a881b7301f668e4d2970261271cf79e23208207 8e2546f16c630df70506b0311a40316185504304 928e583edf9cdee08afb5f23670a881536e34ae2 25b82b35f811ab53c4b310fadfec60cd4e232532 4172435a898304c7dbbc0522702ebe6fbaa7bd8f 37b5be744fee04976801cb0cf98ca05f88186bf2 f2f375833c5dccefbbe5412180da75d4d48450de 9ec199bef9322f6216f3aadfc33d65a1fc84912b 998719b97b1cbba1fc6e511496c529d1917cf556 bfc94a6c9e64bffc75e3d936413209c42b3b7923 f90421bb2a74364540f27391f17917bc1d7218de 1d10784cf981f59dc24906d857cd3ee97e335fb5 aa81354e44f2352d1aa2fc71835a3fd89107ff6a bf92b1316a1b9e9db0b38836ce838f83da563a06
```
