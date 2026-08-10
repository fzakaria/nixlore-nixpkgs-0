From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: fix eval on unsupported systems
Date: Mon, 10 Aug 2026 09:48:05 +0000
Message-ID: <542642.c5238569143@nixpkgs.nixlore.dev>
In-Reply-To: <542642@nixpkgs.nixlore.dev>
References: <542642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542642#issuecomment-5238569143
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542642-to-release-26.05 origin/release-26.05
cd .worktree/backport-542642-to-release-26.05
git switch --create backport-542642-to-release-26.05
git cherry-pick -x e5af6ff1c64601053d8ef402cd29e8c1177296e0 a3a4e22a1c67d5b6f15f167016ba1cee6955637b a51d12f0fc27aee5be0687bb1c317705b5fc9372 98341da50fe636ffb13f85104534aa348d0078be 5dbe411c568c11a26f89f2761b56a9fc6ecc8617 42d3f6864e6136841249ca2fad299180ba983e6e cecffd4a1c31eb33a2612427996ac731356a558d 55791a76a2a0f84e37529205f6bd63ba3a12e251 434d5ed55866304f2e117bf0689479f62a1b95cf 499bb1d40e990c66d00b3df4dc6dbde51dff63e1 7d7f7e74bbaa9c22a2b631a9a92310391b9d1a9e
```
