From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] various: use finalAttrs
Date: Thu, 05 Feb 2026 08:26:51 +0000
Message-ID: <486938.c3851829272@nixpkgs.nixlore.dev>
In-Reply-To: <486938@nixpkgs.nixlore.dev>
References: <486938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486938#issuecomment-3851829272
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-486938-to-release-25.11 origin/release-25.11
cd .worktree/backport-486938-to-release-25.11
git switch --create backport-486938-to-release-25.11
git cherry-pick -x 95b818aef4928a61bdc842f442ffb1eac1963cbb 7072712e6c7e7010b988e70a33924065be3418fe 6d511b35b920229fec5cbbef897816641b7d6273 034a17fc0e931263ff014144e846f40f7515e8cc 4a52bbaaa50303ba431850f46673f309a11993e9 35a0098b984216bf0ca7f32f8392ca9c80a2734a f5f2f5e5b1d1e460b862ea2c8addf4d60c9f85ae d37f2a1961732415cafacd74af027ee064a4e104 6a8d682e258c63458d11e9643270cd60b8d4892a 5d04ea3062555470d30c94a2f41c77c1dfddf43d 3d460ad397775ba106f10122c7f43a4c2ccbd720 97061e298c02003fe38ea9c9d8e0ea6fffca03f2 26b3fbc4ce2c491823c53c966822502c2bdced81
```
