From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: fix build with GCC 15
Date: Fri, 02 Jan 2026 06:46:43 +0000
Message-ID: <476129.r3622333483@nixpkgs.nixlore.dev>
In-Reply-To: <476129@nixpkgs.nixlore.dev>
References: <476129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476129#pullrequestreview-3622333483
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ nix-build -A libstrophe
/nix/store/ffrwdyyhadk8r24vnqknih8ziyk31ksd-libstrophe-0.14.0
$ tree result
result
├── include
│   └── strophe.h
└── lib
    ├── libstrophe.a
    ├── libstrophe.la
    ├── libstrophe.so -> libstrophe.so.0.14.0
    ├── libstrophe.so.0 -> libstrophe.so.0.14.0
    ├── libstrophe.so.0.14.0
    └── pkgconfig
        └── libstrophe.pc

4 directories, 7 files
```

Reviewed-by: toastal <toastal@users.noreply.github.com>
