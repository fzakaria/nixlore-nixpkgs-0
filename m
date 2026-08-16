From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.jupyterlab: 4.5.10 -> 4.6.3
Date: Sun, 16 Aug 2026 19:56:22 +0000
Message-ID: <533165.c5309377509@nixpkgs.nixlore.dev>
In-Reply-To: <533165@nixpkgs.nixlore.dev>
References: <533165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165#issuecomment-5309377509
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533165-to-release-26.05 origin/release-26.05
cd .worktree/backport-533165-to-release-26.05
git switch --create backport-533165-to-release-26.05
git cherry-pick -x 01f3e48f340cc787cf8e329d81e6c860410e8e8f 530bca2347c92a5a1a145ed2fdc0e1831ee1107a a60f517b667ed2b10032d5404b1a542cb51a3416 d6d417e9ca5bbc7c482cf4e2a1e860b289d5ba67 d63ab313eb88f1767774e20c8506e41504f37d83 5376537cffb240926657340c7b1f4c7c242e194e 9baffb46cf14c4bdfd61f2fcaa79781f5ce9f2d5 c6e83cd1b03737a0cce368c12e7eee0101c4205d 120a4b76fb7e91b224c9ccf62c28407a9e100aa2 dcaa00acf049953fe46fcbe56ba23783d11fea2b f60595559fcb26405c54552379ec6deb98125705 b54a45f2d666b54eb363b18b4e0050ac2fd96a32 193976f1b5312b9d0db749fdbb0c170088a679ec 8e2c2235177b110d80c31db13be97af7b1061734 9ad3a5e641681e07e9db6802d10a3ba2b165d780 fbc43fe0b97519a8f9b47b25eb35f34227cf632e 328586943cc974cbcef450e4a536d0dd95e8f7b7 691bd18e958fbf30cab0494adad9e7e86e306312 d9c14c8ca1be6ead227633ebfd9e0b2398307010
```
