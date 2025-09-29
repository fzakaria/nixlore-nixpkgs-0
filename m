From: "Vortriz" <Vortriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Mon, 29 Sep 2025 12:04:48 +0000
Message-ID: <445298.c3346570237@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3346570237
X-GitHub-Login: Vortriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixpkgs commit - `a1f79a1770d05af18111fbbe2a3ab2c42c0f6cd0`

- `LD_LIBRARY_PATH` - `/nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib /nix/store/ycysdrcyic1x92l8fmnsn65sp4ck21nj-qtsvg-6.9.1/lib /nix/store/079mcvxm0cm6qz127plxh17c1s856mb6-qttools-6.9.1/lib /nix/store/l6cni2za2scx5mwx0br54abwxwzbwma6-qtwayland-6.9.1/lib /nix/store/216f7mshbc5d33sbzd3ws6m829vsf5il-qtdeclarative-6.9.1/lib /nix/store/777j0jxpj9v2j3ykk70d02lph2qmr1xg-qt5compat-6.9.1/lib /nix/store/xxm9rhjdxpmp1kdjcq3j0gzc1b4s4y00-wayland-1.24.0/lib /nix/store/g5mn67yv0rhkb96plhdwnjgs1kqjdmaj-qtkeychain-0.15.0/lib /nix/store/2m7bdy2qpg9hrxgr3c2x4944lmvyrhx5-layer-shell-qt-6.4.4/lib /nix/store/lq3cxfs40bk4c3rdc4qbvj3imlgl2hyf-minizip-1.3.1/lib /nix/store/plh5jkjblxmggnm7ijdq036am36pl9r3-grpc-tools-1.12.4/lib /nix/store/82dkd41796gz81i8nqx70xjcajy32p3q-protobuf-31.1/lib /nix/store/whnr2rydma74q97zs56ic601ixs88njg-nodejs-22.17.0/lib /nix/store/nvf8pc49xlazbvxlmxzlk1axkbhyy032-minizip-ng-4.0.9/lib /nix/store/0ffkdiy8lqnpkdan1iykd6i4inzpmy5r-cmark-gfm-0.29.0.gfm.13/lib /nix/store/2cpb2wnm9pj39qh3c0lz0kal8jkyaivc-libqalculate-5.7.0/lib /run/opengl-driver/lib /run/opengl-driver-32/lib`

- `NIX_LD_LIBRARY_PATH` is empty
