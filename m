From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzpfms: init at 0.4.1
Date: Wed, 12 Nov 2025 05:02:16 +0000
Message-ID: <460848.c3519980895@nixpkgs.nixlore.dev>
In-Reply-To: <460848@nixpkgs.nixlore.dev>
References: <460848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460848#issuecomment-3519980895
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460848`
Commit: `a38994a0b1f70cd2f507ccab1a45de1f3161e11a`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tzpfms

---

Error logs: `aarch64-linux`

tzpfms
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/rw4pbd7k1p5y5shghrin4vdhi1ha9100-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/kkah9dhf55harqvqpqpk61ggzac5b8mg-bash-5.3p3/bin/bash
g++ -g -O3 -std=c++17 -fno-exceptions -fno-rtti -Wall -Wextra -pipe -fPIC -I/nix/store/3h88r0n4kvss82j7gfjabmsy3bksh1s6-zfs-user-2.3.4-dev/include/libzfs -I/nix/store/3h88r0n4kvss82j7gfjabmsy3bksh1s6-zfs-user-2.3.4-dev/include/libspl -I/nix/store/zqjp5aj4fdr4r0hh09h37v867dmfh8gg-openssl-3.6.0-dev/include -I/nix/store/kbhxxb5pmxn27cgzinni9609829ian7f-util-linux-minimal-2.41.2-dev/include/blkid -I/nix/store/kbhxxb5pmxn27cgzinni9609829ian7f-util-linux-minimal-2.41.2-dev/include/uuid -I/nix/store/b60mgkj13lqkpkxbdvk5mp1z0dbnnmlj-libtirpc-1.3.7-dev/include/tirpc -I/nix/store/gf9gccpv89cpq9jii4w9105byp9rhby9-zlib-1.3.1-dev/include -I/nix/store/h35hrr84p128zf3nlz2k23ph44f5jn9c-tpm2-tss-4.1.3-dev/include -I/nix/store/h35hrr84p128zf3nlz2k23ph44f5jn9c-tpm2-tss-4.1.3-dev/include/tss2 -MD -DTZPFMS_VERSION=&#x27;&quot;0.4.1&quot;&#x27; -c -o /nix/store/2aqdj4rndxqglixl0v89917czjh1alr8-tzpfms-0.4.1/build/obj/bin/zfs-tpm-list.o src/bin/zfs-tpm-list.cpp
src/bin/zfs-tpm-list.cpp:16:21: error: enumerator value &#x27;-1&#x27; is outside the range of underlying type &#x27;char&#x27;
   16 |         none     = -1,
      |                     ^
make: *** [Makefile:155: /nix/store/2aqdj4rndxqglixl0v89917czjh1alr8-tzpfms-0.4.1/build/obj/bin/zfs-tpm-list.o] Error 1</pre>
