From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wasmtime: 45.0.2 -> 46.0.1, python3Packages.wasmtime: 45.0.0 -> 46.0.1
Date: Fri, 10 Jul 2026 20:35:40 +0000
Message-ID: <535388.c4939337144@nixpkgs.nixlore.dev>
In-Reply-To: <535388@nixpkgs.nixlore.dev>
References: <535388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535388#issuecomment-4939337144
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535388-to-release-26.05 origin/release-26.05
cd .worktree/backport-535388-to-release-26.05
git switch --create backport-535388-to-release-26.05
git cherry-pick -x 73296faa01a0bff12ce8198bc3f13914ee6e8d80 8fb3a336256d4e791aa857f3fb4314cda26d3429 3b63a22964ecaac3cebce1d291a7ac3db6f6f662 3b1886d2c913ce4e4c2a969514dc84ab14a68216 75dd5d573a2d17871448a879ecfbdc5cf43c9b49 6b035af055bbbb0604daa442b8dccb868962ae13
```
