From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_LAStools:_2.0.3_=E2=86=92_2.0.4?=
Date: Sun, 26 Oct 2025 13:14:48 +0000
Message-ID: <455750.r3381087947@nixpkgs.nixlore.dev>
In-Reply-To: <455750@nixpkgs.nixlore.dev>
References: <455750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455750#pullrequestreview-3381087947
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream changelog looks good.

Builds for me on `x86_64-linux`.

Since it's `unfree`, will `ofborg` test it?

I also built its only consumer in nixpkgs `python3Packages.cgal`:
```
NIXPKGS_ALLOW_UNFREE=1 NIX_PATH=nixpkgs=. nix-build --no-out-link --expr "(import <nixpkgs> {}).python3Packages.cgal.override { withLAS = true; }"
```
That builds and also its tests pass.

I'm clicking "Merge when ready".

Reviewed-by: nh2 <nh2@users.noreply.github.com>
