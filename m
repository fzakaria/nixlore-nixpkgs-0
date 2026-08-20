From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [staging] perlPackages: bulk security updates
Date: Thu, 20 Aug 2026 06:59:38 +0000
Message-ID: <551221.c5352515862@nixpkgs.nixlore.dev>
In-Reply-To: <551221@nixpkgs.nixlore.dev>
References: <551221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551221#issuecomment-5352515862
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-551221-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-551221-to-staging-26.05
git switch --create backport-551221-to-staging-26.05
git cherry-pick -x f8629eeb4bd1f78b65bad68576a6d560a10f47ce 27574bbdf94ffde412ac7343ae367dca5785e4d8 aa5e047da036ff9e1165a1323e09e49b438537c8 11acdf3f307c8aa708e62655b7eab4832ac732eb 079bcf2560f70325dfcf937984fd4ac85f3f7e80 b3b347504e08b7e453dcf4fe8c58e7fa36a3aeef 26c50f57329a0da8224b771b36d1aa9f5ee1c015 b2a490b6534095408f0449fcc565f626df639935 2f2c8475756fe4a204a20a2d400a68a7d911bfb0 4114dbc5bcf69cae580a228ff22498a26b9fbe5d 0d1907cd9fc18179000472f036fff8b23b7ffa42 dda5a5d9a982a1b411fdbdf96afdf364140f49db d56e5a7696268bcaa4678acf321a758f9baa3221 eb5ca223180217b72d0b28da37f8f41e241ff9bc 61d5a4891aaa93359e2d1105282f84d7f960d10d d3a1694c8f48ccce9932b5b10a4c914ff82ec4e5 7b1e682245c0c05aae0541b1697b472c7f74d578 d4db41d8bfa5e92019bdf43e5a932f600224afef 709e8699ab3e17bfdaf02e11cf0e8e2996491360
```
