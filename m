From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blackmagic-desktop-video,linuxPackages.decklink: 16.3 -> 16.6, unbreak
Date: Sat, 31 Oct 2026 04:46:40 +0000
Message-ID: <581261.c6539181062@nixpkgs.nixlore.dev>
In-Reply-To: <581261@nixpkgs.nixlore.dev>
References: <581261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581261#issuecomment-6539181062
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to figure out why the 6.x kernel builds are failing. Marking as draft in the meantime.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581261 --checkout commit`
Commit: `53330e977982c0a1872b5e4ca6a68798a932f3df`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- linuxKernel.packages.linux_6_12.decklink
- linuxKernel.packages.linux_6_6.decklink
- linuxKernel.packages.linux_6_1.decklink

  ✅ 7 packages built:

- blackmagic-desktop-video
- linuxKernel.packages.linux_7_2.decklink
- linuxPackages.decklink (linuxKernel.packages.linux_6_18.decklink)
- linuxPackages_latest.decklink (linuxKernel.packages.linux_7_3.decklink)
- linuxPackages_xanmod_latest.decklink (linuxKernel.packages.linux_xanmod_latest.decklink, linuxPackages_xanmod_stable.decklink)
- linuxPackages_xanmod.decklink (linuxKernel.packages.linux_xanmod.decklink)
- linuxPackages_zen.decklink (linuxKernel.packages.linux_zen.decklink)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_6_12.decklink
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: Entering directory &#x27;/nix/store/9y6jyzavjylvih34zcbwcyzgfcdhjvjd-linux-6.12.114-dev/lib/modules/6.12.114/build&#x27;
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_serial.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_core.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_lib.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_dma.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_gate.o
  LD [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic.o
  MODPOST /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/Module.symvers
/build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/.bmd-support.o.cmd: No such file or directory
make[2]: *** [/nix/store/9y6jyzavjylvih34zcbwcyzgfcdhjvjd-linux-6.12.114-dev/lib/modules/6.12.114/source/scripts/Makefile.modpost:145: /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/Module.symvers] Error 1
make[1]: *** [/nix/store/9y6jyzavjylvih34zcbwcyzgfcdhjvjd-linux-6.12.114-dev/lib/modules/6.12.114/source/Makefile:1934: modpost] Error 2
make: *** [/nix/store/9y6jyzavjylvih34zcbwcyzgfcdhjvjd-linux-6.12.114-dev/lib/modules/6.12.114/source/Makefile:224: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/9y6jyzavjylvih34zcbwcyzgfcdhjvjd-linux-6.12.114-dev/lib/modules/6.12.114/build&#x27;</pre>

linuxKernel.packages.linux_6_6.decklink
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: Entering directory &#x27;/nix/store/zz7mwikpvz5c8r4allmkd9mf839zmy5s-linux-6.6.160-dev/lib/modules/6.6.160/build&#x27;
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_serial.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_core.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_lib.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_dma.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_gate.o
  LD [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic.o
  MODPOST /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/Module.symvers
/build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/.bmd-support.o.cmd: No such file or directory
make[2]: *** [/nix/store/zz7mwikpvz5c8r4allmkd9mf839zmy5s-linux-6.6.160-dev/lib/modules/6.6.160/source/scripts/Makefile.modpost:145: /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/Module.symvers] Error 1
make[1]: *** [/nix/store/zz7mwikpvz5c8r4allmkd9mf839zmy5s-linux-6.6.160-dev/lib/modules/6.6.160/source/Makefile:1900: modpost] Error 2
make: *** [/nix/store/zz7mwikpvz5c8r4allmkd9mf839zmy5s-linux-6.6.160-dev/lib/modules/6.6.160/source/Makefile:234: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/zz7mwikpvz5c8r4allmkd9mf839zmy5s-linux-6.6.160-dev/lib/modules/6.6.160/build&#x27;</pre>

linuxKernel.packages.linux_6_1.decklink
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: Entering directory &#x27;/nix/store/mbqli11d4pla3j5qbsf60sy11ahwkwix-linux-6.1.190-dev/lib/modules/6.1.190/build&#x27;
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_serial.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_core.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_lib.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_dma.o
  CC [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic_gate.o
  LD [M]  /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/blackmagic.o
  MODPOST /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/Module.symvers
/build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/.bmd-support.o.cmd: No such file or directory
make[1]: *** [/nix/store/mbqli11d4pla3j5qbsf60sy11ahwkwix-linux-6.1.190-dev/lib/modules/6.1.190/source/scripts/Makefile.modpost:127: /build/desktopvideo-16.5a1-x86_64/usr/src/blackmagic-16.5a1/Module.symvers] Error 1
make: *** [/nix/store/mbqli11d4pla3j5qbsf60sy11ahwkwix-linux-6.1.190-dev/lib/modules/6.1.190/source/Makefile:1977: modpost] Error 2
make: Leaving directory &#x27;/nix/store/mbqli11d4pla3j5qbsf60sy11ahwkwix-linux-6.1.190-dev/lib/modules/6.1.190/build&#x27;</pre>
