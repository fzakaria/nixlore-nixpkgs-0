From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] niftyseg: fix build with cmake4, mark as broken on darwin
Date: Tue, 04 Nov 2025 15:27:28 +0000
Message-ID: <458503.c3486573814@nixpkgs.nixlore.dev>
In-Reply-To: <458503@nixpkgs.nixlore.dev>
References: <458503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458503#issuecomment-3486573814
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458503`
Commit: [`5f2b97539d1ce581d6b3eb92a711ca5d6a1865e7`](https://github.com/NixOS/nixpkgs/commit/5f2b97539d1ce581d6b3eb92a711ca5d6a1865e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f2b97539d1ce581d6b3eb92a711ca5d6a1865e7..pull/458503/head))
Merge: [`57a3edc67d8db3ea91615a53535bec63d005edbc`](https://github.com/NixOS/nixpkgs/commit/57a3edc67d8db3ea91615a53535bec63d005edbc)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19073490026

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- niftyseg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- niftyseg

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- niftyseg

---

Error logs: `x86_64-darwin`

niftyseg
<pre>/nix/build/nix-8882-83785578/source/seg-lib/_seg_LoAd.cpp:3530:9: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 3530 |         register int currclass;
      |         ^~~~~~~~
/nix/build/nix-8882-83785578/source/seg-lib/_seg_LoAd.cpp:3640:9: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 3640 |         register int currclass;
      |         ^~~~~~~~
/nix/build/nix-8882-83785578/source/seg-lib/_seg_LoAd.cpp:3747:9: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 3747 |         register int currclass;
      |         ^~~~~~~~
1 error generated.
7 errors generated.
make[2]: *** [seg-lib/CMakeFiles/_seg_LabFusion.dir/build.make:79: seg-lib/CMakeFiles/_seg_LabFusion.dir/_seg_LabFusion.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:420: seg-lib/CMakeFiles/_seg_LabFusion.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[2]: *** [seg-lib/CMakeFiles/_seg_EM.dir/build.make:79: seg-lib/CMakeFiles/_seg_EM.dir/_seg_EM.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:385: seg-lib/CMakeFiles/_seg_EM.dir/all] Error 2
15 errors generated.
make[2]: *** [seg-lib/CMakeFiles/_seg_LoAd.dir/build.make:79: seg-lib/CMakeFiles/_seg_LoAd.dir/_seg_LoAd.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:350: seg-lib/CMakeFiles/_seg_LoAd.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- niftyseg

---

Error logs: `aarch64-darwin`

niftyseg
<pre>/nix/build/nix-6261-4166964059/source/seg-lib/_seg_LoAd.cpp:3530:9: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 3530 |         register int currclass;
      |         ^~~~~~~~
/nix/build/nix-6261-4166964059/source/seg-lib/_seg_LoAd.cpp:3640:9: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 3640 |         register int currclass;
      |         ^~~~~~~~
/nix/build/nix-6261-4166964059/source/seg-lib/_seg_LoAd.cpp:3747:9: error: ISO C++17 does not allow &#x27;register&#x27; storage class specifier [-Wregister]
 3747 |         register int currclass;
      |         ^~~~~~~~
7 errors generated.
make[2]: *** [seg-lib/CMakeFiles/_seg_EM.dir/build.make:79: seg-lib/CMakeFiles/_seg_EM.dir/_seg_EM.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:385: seg-lib/CMakeFiles/_seg_EM.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
1 error generated.
make[2]: *** [seg-lib/CMakeFiles/_seg_LabFusion.dir/build.make:79: seg-lib/CMakeFiles/_seg_LabFusion.dir/_seg_LabFusion.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:420: seg-lib/CMakeFiles/_seg_LabFusion.dir/all] Error 2
15 errors generated.
make[2]: *** [seg-lib/CMakeFiles/_seg_LoAd.dir/build.make:79: seg-lib/CMakeFiles/_seg_LoAd.dir/_seg_LoAd.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:350: seg-lib/CMakeFiles/_seg_LoAd.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
