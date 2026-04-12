From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox: fix darwin build
Date: Sun, 12 Apr 2026 01:29:23 +0000
Message-ID: <509098.c4230514985@nixpkgs.nixlore.dev>
In-Reply-To: <509098@nixpkgs.nixlore.dev>
References: <509098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509098#issuecomment-4230514985
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509098`
Commit: `da000bc1fdf44da28670f2ce7a1cc341a8f243fa`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- open-watcom-v2
- open-watcom-v2-full
- open-watcom-v2-full-unwrapped
- open-watcom-v2-unwrapped

  :white_check_mark: 2 packages built:

- dosbox
- keen4

---

Error logs: `aarch64-darwin`

open-watcom-v2-full-unwrapped
<pre>cc nexpand.obj
cc nfree.obj
cc nheapchk.obj
cc nheapmin.obj
cc nheapset.obj
cc nheapunl.obj
cc nheapwal.obj
cc nmalloc.obj
cc nmemneed.obj
cc nmsize.obj
cc nrealloc.obj
cc sbrkwnt.obj
lib clib3s.lib
= 01:29:14 /nix/var/nix/builds/nix-7560-1460681199/source/bld/clib/intel/library/linux.386/mf_r =
cc chipbug.obj
Trap
Error(E42): Last command making (chipbug.obj) returned a bad status
Error(E02): Make execution terminated
&lt;pmake -d build          -h&gt; =&gt; non-zero return: 512
Build failed</pre>

open-watcom-v2-unwrapped
<pre>cc heapgrow.obj
cc mem.obj
cc memavl.obj
cc memmax.obj
cc ncalloc.obj
cc nexpand.obj
cc nfree.obj
cc nheapchk.obj
cc nheapmin.obj
cc nheapset.obj
cc nheapunl.obj
cc nheapwal.obj
cc nmalloc.obj
cc nmemneed.obj
cc nmsize.obj
cc nrealloc.obj
cc sbrkwnt.obj
lib clib3s.lib
= 01:29:14 /nix/var/nix/builds/nix-7560-1460681198/source/bld/clib/intel/library/linux.386/mf_r =
cc chipbug.obj</pre>
