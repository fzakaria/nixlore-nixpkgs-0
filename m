From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: 1.18.1 -> 1.18.4
Date: Wed, 24 Jun 2026 04:26:23 +0000
Message-ID: <533862.c4785861172@nixpkgs.nixlore.dev>
In-Reply-To: <533862@nixpkgs.nixlore.dev>
References: <533862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533862#issuecomment-4785861172
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533862`
Commit: `5147d81a5c5813b08631af9f8235d950b7c444b7`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- bindfs

---

bindfs
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/55976waa157aqb1ncbwm6b8sa64b6m3h-bash-5.3p9/bin/bash
make  all-recursive
make[1]: Entering directory &#x27;/nix/var/nix/builds/nix-1179-2069497352/bindfs-1.18.4&#x27;
Making all in src
make[2]: Entering directory &#x27;/nix/var/nix/builds/nix-1179-2069497352/bindfs-1.18.4/src&#x27;
clang -std=gnu23 -DHAVE_CONFIG_H -I. -I..  -D_REENTRANT -D_FILE_OFFSET_BITS=64 -D_XOPEN_SOURCE=700 -D__BSD_VISIBLE=1 -D_BSD_SOURCE -D_DEFAULT_SOURCE -D_DARWIN_BETTER_REALPATH -D_DARWIN_C_SOURCE -D_FILE_OFFSET_BITS=64 -I/nix/store/ybgsfaxnfvmra4fvh4dn05p5j68gn1fp-macfuse-stubs-5.1.3/include/fuse    -std=gnu11 -Wall -Wextra -Wpedantic -fno-common -Wno-language-extension-token -Wno-dollar-in-identifier-extension -DFUSE_DARWIN_ENABLE_EXTENSIONS=0 -g -O2 -c -o bindfs.o bindfs.c
bindfs.c:1793:19: error: incompatible function pointer types initializing &#x27;int (*)(const char *, const char *, const char *, size_t, int, uint32_t)&#x27; (aka &#x27;int (*)(const char *, const char *, const char *, unsigned long, int, unsigned int)&#x27;) with an expression of type &#x27;int (const char *, const char *, const char *, size_t, int)&#x27; (aka &#x27;int (const char *, const char *, const char *, unsigned long, int)&#x27;) [-Wincompatible-function-pointer-types]
 1793 |     .setxattr   = bindfs_setxattr,
      |                   ^~~~~~~~~~~~~~~
bindfs.c:1794:19: error: incompatible function pointer types initializing &#x27;int (*)(const char *, const char *, char *, size_t, uint32_t)&#x27; (aka &#x27;int (*)(const char *, const char *, char *, unsigned long, unsigned int)&#x27;) with an expression of type &#x27;int (const char *, const char *, char *, size_t)&#x27; (aka &#x27;int (const char *, const char *, char *, unsigned long)&#x27;) [-Wincompatible-function-pointer-types]
 1794 |     .getxattr   = bindfs_getxattr,
      |                   ^~~~~~~~~~~~~~~
2 errors generated.
make[2]: *** [Makefile:462: bindfs.o] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-1179-2069497352/bindfs-1.18.4/src&#x27;
make[1]: *** [Makefile:411: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-1179-2069497352/bindfs-1.18.4&#x27;
make: *** [Makefile:343: all] Error 2</pre>
