From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty{,-bin}: 1.1.3 -> 1.2.0
Date: Fri, 19 Sep 2025 06:46:20 +0000
Message-ID: <443221.c3310832962@nixpkgs.nixlore.dev>
In-Reply-To: <443221@nixpkgs.nixlore.dev>
References: <443221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443221#issuecomment-3310832962
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also applied the second PR you did https://github.com/ghostty-org/ghostty/pull/8769 but I'm getting the same error still.
```
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/4fb18c5218bdba0a30c08d6fdb7c73611644f62d4cadaa6e37c18daf161c9766 
install
+- install ghostty
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following command terminated unexpectedly:
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/4fb18c5218bdba0a30c08d6fdb7c73611644f62d4cadaa6e37c18daf161c9766 
Build Summary: 156/159 steps succeeded; 1 failed
install transitive failure
+- install ghostty transitive failure
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following build command failed with exit code 1:
/build/source/.zig-cache/o/96a37501e785616a9d1c4751f86d2320/build /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig /build/source /build/source/.zig-cache /build/tmp.gw8fNa66I2 --seed 0x2e354a92 -Z9337d3ed3b3152c0 -Dcpu=baseline -Doptimize=ReleaseFast --color off --system -Dversion-string=1.2.0 -fsys=glslang --search-prefix /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0 --verbose
```
