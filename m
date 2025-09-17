From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty{,-bin}: 1.1.3 -> 1.2.0
Date: Wed, 17 Sep 2025 13:04:24 +0000
Message-ID: <443221.c3302923815@nixpkgs.nixlore.dev>
In-Reply-To: <443221@nixpkgs.nixlore.dev>
References: <443221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443221#issuecomment-3302923815
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe number of threads?
> 
> ```
> 130 NO_COLOR=1 pkg-config pango --cflags --libs
> 131 NO_COLOR=1 pkg-config harfbuzz-gobject --cflags --libs
> 132 NO_COLOR=1 pkg-config gmodule-2.0 --cflags --libs
> 133 NO_COLOR=1 pkg-config gdk-pixbuf-2.0 --cflags --libs
> 134 /nix/store/ilpzihsg7avag4a0z4arwgkzar3h5jzq-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/4751c7131a7bcb41842783dfaca6ef398f8d6>
> 135 install
> 136 +- install ghostty
> 137    +- zig build-exe ghostty ReleaseFast native-native failure
> 138 error: the following command terminated unexpectedly:
> 139 /nix/store/ilpzihsg7avag4a0z4arwgkzar3h5jzq-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/4751c7131a7bcb41842783dfaca6ef398f8d6>
> 140 Build Summary: 154/157 steps succeeded; 1 failed
> 141 install transitive failure
> 142 +- install ghostty transitive failure
> 143    +- zig build-exe ghostty ReleaseFast native-native failure
> 144 error: the following build command failed with exit code 1:
> 145 /build/source/.zig-cache/o/10e1d1b2179e3084f4027dba5c159b6a/build /nix/store/ilpzihsg7avag4a0z4arwgkzar3h5jzq-zig-0.14.1/bin/zig /nix/store/i>
> ```

I'm getting the same error as you do on my end
