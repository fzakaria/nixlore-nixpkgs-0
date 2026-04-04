From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libguestfs: 1.56.2 -> 1.58.1; guestfs-tools: 1.52.3 -> 1.54.0
Date: Sat, 04 Apr 2026 09:33:32 +0000
Message-ID: <506530.c4186840845@nixpkgs.nixlore.dev>
In-Reply-To: <506530@nixpkgs.nixlore.dev>
References: <506530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506530#issuecomment-4186840845
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506530`
Commit: `f8537e1e9e3f374a72a6a030ab21068298926708`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- guestfs-tools

  :white_check_mark: 12 packages built:

- diffoscope
- diffoscope.dist
- diffoscope.man
- libguestfs (python313Packages.guestfs)
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- nixpkgs-manual
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- vagrant
- virt-v2v

---

Error logs: `x86_64-linux`

guestfs-tools
<pre>warning: Run &#x27;make&#x27; at the top level to build structs-cleanups.c structs-cleanups.h structs-print.c structs-print.h
make  all-am
make[3]: Entering directory &#x27;/build/guestfs-tools-1.52.3/common/structs&#x27;
warning: Run &#x27;make&#x27; at the top level to build ../../generator/generator
warning: Run &#x27;make&#x27; at the top level to build structs-cleanups.c structs-cleanups.h structs-print.c structs-print.h
  CC       libstructs_la-structs-cleanups.lo
  CC       libstructs_la-structs-print.lo
structs-print.c: In function &#x27;guestfs_int_print_application2_indent&#x27;:
structs-print.c:66:63: error: &#x27;struct guestfs_application2&#x27; has no member named &#x27;app2_spare1&#x27;; did you mean &#x27;app2_spare2&#x27;?
   66 |   fprintf (dest, &quot;%sapp2_spare1: %s%s&quot;, indent, application2-&gt;app2_spare1, linesep);
      |                                                               ^~~~~~~~~~~
      |                                                               app2_spare2
make[3]: *** [Makefile:654: libstructs_la-structs-print.lo] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory &#x27;/build/guestfs-tools-1.52.3/common/structs&#x27;
make[2]: *** [Makefile:556: all] Error 2
make[2]: Leaving directory &#x27;/build/guestfs-tools-1.52.3/common/structs&#x27;
make[1]: *** [Makefile:884: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/guestfs-tools-1.52.3&#x27;
make: *** [Makefile:798: all] Error 2</pre>
