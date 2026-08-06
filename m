From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] annot: init at 0.19.0
Date: Thu, 06 Aug 2026 11:49:48 +0000
Message-ID: <520338.c5204251392@nixpkgs.nixlore.dev>
In-Reply-To: <520338@nixpkgs.nixlore.dev>
References: <520338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520338#issuecomment-5204251392
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fails for me with:

```
copying path '/nix/store/cv09d16nz9pp6mvb16w10aki5wjip6rw-perl-5.42.0-env' from 'https://cache.nixos.org'
pythoncheck.sh> building '/nix/store/sjkxskn749mxmh9h6xivf2d3h9bij3y0-pythoncheck.sh.drv'
pythoncheck.sh> building '/nix/store/2k64c9sxwqxrwd9nhr3mjn4hjnac5b0l-pythoncheck.sh.drv'
pythoncheck.sh> building '/nix/store/m6cdq2q9h72dp4b71xzh5377zj82prii-pythoncheck.sh.drv'
pythoncheck.sh> building '/nix/store/gd36ddvj012vnrriq6xh3sa3d5bwxfkf-pythoncheck.sh.drv'
copying path '/nix/store/j07k0m4dwbk5iymj6kmp8dx4v7g608xi-moreutils-0.70' from 'https://cache.nixos.org'
replace-workspace-values> building '/nix/store/lmgf8plvkhr2xalh74swbq0s3f2q34sb-replace-workspace-values.drv'
fetch-cargo-vendor-util> building '/nix/store/34rpzypzidj1d1phdwfrcrr76y70npp6-fetch-cargo-vendor-util.drv'
source> 100  4.42M   0  4.42M   0      0  1.11M      0           00:03          1.31M
source> unpacking source archive /nix/var/nix/b/7h6a3gm9lgfgwb6f7mwaqw9jxd/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/fvyjydc6yab49amivj5ks425jv84fcqn-source.drv':
           likely URL: (unknown)
            specified: sha256-h6Mr/c1NLOSD5mRnd9KRL7fAYqCviBiVXoREUOW1oaA=
                  got: sha256-T9CG5S0H90xYNP5QcbuINNEIEGLVCqR7HRX4XYNrgM4=
        expected path: /nix/store/id5r3p8d2wz8gyz7xkd9a7s3iwx9b1ni-source
             got path: /nix/store/zx605g3fh4mfibxnd0arykcb1lj77w5y-source
error: 1 dependencies of derivation '/nix/store/p2ad4x108y34bc526pkizgn9ps6dpjfs-annot-pnpm-deps.drv' failed to build
error: 1 dependencies of derivation '/nix/store/31gi76jdhazik5x0i642kccv7p6mniwy-annot-0.19.0-vendor-staging.drv' failed to build
copying path '/nix/store/30vxq1swhjzrxq29mvzhf0b4xcvqmzds-rustc-wrapper-1.97.1' from 'https://cache.nixos.org'
copying path '/nix/store/qxkwknjc7vxn3bgikxkpf0bzz76w1cwi-cargo-1.97.1' from 'https://cache.nixos.org'
error: 1 dependencies of derivation '/nix/store/ncvr535l37jjwhqj9lz4kf1gy5984675-annot-0.19.0-vendor.drv' failed to build
copying path '/nix/store/l7d07w9nqxbj4fzimxh1g7zx0avjk7n1-tauri-hook' from 'https://cache.nixos.org'
copying path '/nix/store/wwwxgh2l5p5q43c87xl86nl1h2qi1d30-auditable-cargo-1.97.1' from 'https://cache.nixos.org'
error: 3 dependencies of derivation '/nix/store/lwpvzz58nrw0nf949z2wdpvj3arjdpw8-annot-0.19.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fwhaq8wpf35v6v0g3p7jx1sszcpfmd13-review-shell.drv' failed to build
┏━ 1 Errors: 
┃ error: hash mismatch in fixed-output derivation '/nix/store/fvyjydc6yab49amivj5ks425jv84fcqn-source.d…
┃            likely URL: (unknown)
┃             specified: sha256-h6Mr/c1NLOSD5mRnd9KRL7fAYqCviBiVXoREUOW1oaA=
┃                   got: sha256-T9CG5S0H90xYNP5QcbuINNEIEGLVCqR7HRX4XYNrgM4=
┃         expected path: /nix/store/id5r3p8d2wz8gyz7xkd9a7s3iwx9b1ni-source
┃              got path: /nix/store/zx605g3fh4mfibxnd0arykcb1lj77w5y-source
```

Do you have any idea why that is? the Code did look innocent to me.
