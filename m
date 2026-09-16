From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] meson: 1.10.2 -> 1.12.0, modernize
Date: Wed, 16 Sep 2026 06:52:49 +0000
Message-ID: <548621.c5693297789@nixpkgs.nixlore.dev>
In-Reply-To: <548621@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621#issuecomment-5693297789
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also broke `nixVersions.nix_2_31` in `staging` as:

```
$ nix build --no-link -f. nixVersions.nix_2_31 -j1 -L
...
nix-store> build flags: -j16
nix-store> ninja: error: 'build/derivation-building-goal.cc', needed by 'libnixstore.so.p/meson-generated_.._build_derivation-building-goal.cc.o', missing and no known rule to make it
```
