From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Tue, 18 Aug 2026 15:10:51 +0000
Message-ID: <541797.c5330157257@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5330157257
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541797-to-release-26.05 origin/release-26.05
cd .worktree/backport-541797-to-release-26.05
git switch --create backport-541797-to-release-26.05
git cherry-pick -x c9dbdd6408e891c86719a18bd3f52bf4aedb5d81 853cde0e779827b3f7fd1d8017ce74f348aa8ad2 0f6109b7991a964f892418ffb8a72f5ffa2e4766 a38b849ba4d688b8de2580eddb9f1c2653192ff4 1d597c0d8a42dfe7bd2e245273462b3f4fe7f6af 3ac2da7d31d94388cd6493934d0c2bf6d2f8cb98 68c65082659e2cd68a1e03fee395c61c44080901 ffa34e2ae42594a22c51b5a2c4acffce63cd2550 11b5a8d2355769ef9ab82a43f32302078d116570 cc09ca4e4b97bfe268acf3cba3b731143a358d24 e8ec89d76f69364bc3cb3c33568fc75641ebb6f6 8f7f02caade42f612c7e3b76662fa3d103729d1b 9ab29d8bf2e0d87cf6947b76ef96236d3633bb08 124e44e7fa9a3f7079de8ca8b14a194be84811a0 5c53c37c3fae1a17f1063979955a016cfcfa18f7 3bc15ebf22d74a091c3c0647b90518d41496e517 e49e695680e72b04979d576bc0329188989927c0 a162c0b8e614fb0c73ae49ddc63fd6c0086942c1
```
