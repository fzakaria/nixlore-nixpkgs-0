From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tbs: 20250510 -> 20260724
Date: Fri, 13 Nov 2026 22:54:16 +0000
Message-ID: <585121.c6866962521@nixpkgs.nixlore.dev>
In-Reply-To: <585121@nixpkgs.nixlore.dev>
References: <585121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585121#issuecomment-6866962521
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585121`
Commit: `fa2496424714e2642a98c60c5c5de25b77450f56`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- linuxKernel.packages.linux_6_6.tbs

  ✅ 2 packages built:

- linuxKernel.packages.linux_6_1.tbs
- linuxKernel.packages.linux_6_12.tbs

---

linuxKernel.packages.linux_6_6.tbs
<pre>  CC [M]  /build/media_build/v4l/ar0521.o
  CC [M]  /build/media_build/v4l/bt819.o
  CC [M]  /build/media_build/v4l/bt856.o
  CC [M]  /build/media_build/v4l/bt866.o
  CC [M]  /build/media_build/v4l/ccs-core.o
/build/media_build/v4l/ccs-core.c: In function &#x27;ccs_set_ctrl&#x27;:
/build/media_build/v4l/ccs-core.c:668:21: error: too many arguments to function &#x27;pm_runtime_get_if_active&#x27;; expected 1, have 2
  668 |         pm_status = pm_runtime_get_if_active(&amp;client-&gt;dev, true);
      |                     ^~~~~~~~~~~~~~~~~~~~~~~~               ~~~~
In file included from /build/media_build/v4l/ccs-core.c:22:
/nix/store/hw5cmfiwwjib2z45i5ar2y4c3fgb1xm7-linux-6.6.162-dev/lib/modules/6.6.162/source/include/linux/pm_runtime.h:76:12: note: declared here
   76 | extern int pm_runtime_get_if_active(struct device *dev);
      |            ^~~~~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/hw5cmfiwwjib2z45i5ar2y4c3fgb1xm7-linux-6.6.162-dev/lib/modules/6.6.162/source/scripts/Makefile.build:243: /build/media_build/v4l/ccs-core.o] Error 1
make[3]: *** [/nix/store/hw5cmfiwwjib2z45i5ar2y4c3fgb1xm7-linux-6.6.162-dev/lib/modules/6.6.162/source/Makefile:1948: /build/media_build/v4l] Error 2
make[2]: *** [/nix/store/hw5cmfiwwjib2z45i5ar2y4c3fgb1xm7-linux-6.6.162-dev/lib/modules/6.6.162/source/Makefile:234: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/hw5cmfiwwjib2z45i5ar2y4c3fgb1xm7-linux-6.6.162-dev/lib/modules/6.6.162/build&#x27;
make[1]: *** [Makefile:53: default] Error 2
make[1]: Leaving directory &#x27;/build/media_build/v4l&#x27;
make: *** [Makefile:26: all] Error 2</pre>
