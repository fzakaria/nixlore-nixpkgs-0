From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: 0.100 -> 0.101
Date: Fri, 02 Jan 2026 08:37:09 +0000
Message-ID: <469560.r3622441666@nixpkgs.nixlore.dev>
In-Reply-To: <469560@nixpkgs.nixlore.dev>
References: <469560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469560#pullrequestreview-3622441666
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ nix-build -A factor-lang
/nix/store/mmcmwsdf476pc21ajnsgi4v31kn8b0c0-factor-lang-env-0.101
$ tree result
result
├── bin
│   └── factor
├── lib
│   └── factor
│       ├── basis -> /nix/store/jqbcv6dh59gvz3cy1nj71k4w4miq0p52-factor-lang-vocabs/lib/factor/basis
│       ├── boot.unix-x86.32.image
│       ├── boot.unix-x86.64.image
│       ├── core -> /nix/store/jqbcv6dh59gvz3cy1nj71k4w4miq0p52-factor-lang-vocabs/lib/factor/core
│       ├── extra -> /nix/store/jqbcv6dh59gvz3cy1nj71k4w4miq0p52-factor-lang-vocabs/lib/factor/extra
│       ├── factor
│       ├── factor.image -> .factor-wrapped.image
│       ├── ld.so.cache
│       ├── libfactor.a
│       ├── libfactor-ffi-test.so
│       ├── LICENSE.txt
│       └── README.md
└── share
    ├── applications
    │   └── Factor.desktop
    └── icons
        └── hicolor
            ├── 128x128
            │   └── apps
            │       └── factor.png
            ├── 16x16
            │   └── apps
            │       └── factor.png
            ├── 256x256
            │   └── apps
            │       └── factor.png
            ├── 32x32
            │   └── apps
            │       └── factor.png
            ├── 48x48
            │   └── apps
            │       └── factor.png
            ├── 512x512
            │   └── apps
            │       └── factor.png
            ├── 64x64
            │   └── apps
            │       └── factor.png
            └── scalable
                └── apps
                    ├── factor.ico
                    └── factor.svg

27 directories, 20 files
```

Launches & has improvements to the Nix UX too

Reviewed-by: toastal <toastal@users.noreply.github.com>
