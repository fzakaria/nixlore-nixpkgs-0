From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: use installFonts hook
Date: Thu, 02 Apr 2026 14:43:25 +0000
Message-ID: <500040.r4051110927@nixpkgs.nixlore.dev>
In-Reply-To: <500040@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040#pullrequestreview-4051110927
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I cannot build `openmoji-color` nor `openmoji-black`:

```
nix-build -I nixpkgs=. --keep-failed --keep-going --show-trace -o openmoji-color -A pkgs.openmoji-color
```

```
...
Done building fonts!
buildPhase completed in 35 minutes 13 seconds
Running phase: installPhase
install flags: -j16 install
ninja: error: loading 'build.ninja': No such file or directory
note: keeping build directory '/nix/var/nix/builds/nix-1442250-2562783016/build'
error: Cannot build '/nix/store/7hxbgbknk15mmfhw4cz10z6zfmzq87fs-openmoji-16.0.0.drv'.
```
