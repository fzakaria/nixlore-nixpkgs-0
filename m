From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] maintainers: remove federicoschonborn (third time's the charm!)
Date: Sun, 07 Sep 2025 19:19:40 +0000
Message-ID: <441011.c3263986024@nixpkgs.nixlore.dev>
In-Reply-To: <441011@nixpkgs.nixlore.dev>
References: <441011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441011#issuecomment-3263986024
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-441011-to-release-25.05 origin/release-25.05
cd .worktree/backport-441011-to-release-25.05
git switch --create backport-441011-to-release-25.05
git cherry-pick -x 9e2cbbfbf7f6b37fd0ed6028e076a8e86d7382a5 fc7db8ff3e70090f3451e8e505db6557d931d167 772e603ae90a66fc8521f6fce8d7aa267a53b0d1 3b62ff91df83af5f5cb6b2184ecc89dd3b999c76 0df17a71611a53898bfbfb68a10cbba9311ff845 2c5b8457d2dd4d7d684d3a7e00eefc168e8cfaf5 3e88759063030071886b8775a09e18d7b81817a1 135bca15a7e226b25cb7f0d9acf38983ffa0686c 4b24e00383ee5264815b09688c1b2d9750ac5c24 903c309ab4ec535830f49a274b9916ced32bcb81
```
