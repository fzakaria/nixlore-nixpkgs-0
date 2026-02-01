From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.podman: 5.6.0 -> 5.7.0
Date: Sun, 01 Feb 2026 01:36:13 +0000
Message-ID: <485789.c3830034676@nixpkgs.nixlore.dev>
In-Reply-To: <485789@nixpkgs.nixlore.dev>
References: <485789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485789#issuecomment-3830034676
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485789`
Commit: `85cdbae26372a4437efe0e89672b366c070e4c08`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nitrokey-fido2-firmware

  :white_check_mark: 16 packages built:

- glances
- glances.dist
- kolla
- kolla.dist
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python313Packages.nethsm
- python313Packages.nethsm.dist
- python313Packages.podman
- python313Packages.podman.dist
- python314Packages.nethsm
- python314Packages.nethsm.dist
- python314Packages.podman
- python314Packages.podman.dist
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist

---

Error logs: `x86_64-linux`

nitrokey-fido2-firmware
<pre>                 from lib/usbd/usbd_conf.h:48,
                 from lib/usbd/usbd_def.h:55,
                 from src/device.c:8:
In function &#x27;__set_MSP&#x27;,
    inlined from &#x27;boot_st_bootloader&#x27; at src/device.c:978:5:
src/cmsis/core_cm4.h:93:28: warning: listing the stack pointer register &#x27;sp&#x27; in a clobber list is deprecated [-Wdeprecated]
   93 |   #define __ASM            __asm                                      /*!&lt; asm keyword for GNU Compiler */
      |                            ^~~~~
src/cmsis/cmsis_gcc.h:190:3: note: in expansion of macro &#x27;__ASM&#x27;
  190 |   __ASM volatile (&quot;MSR msp, %0\n&quot; : : &quot;r&quot; (topOfMainStack) : &quot;sp&quot;);
      |   ^~~~~
src/cmsis/core_cm4.h:93:28: note: the value of the stack pointer after an &#x27;asm&#x27; statement must be the same as it was before the statement
   93 |   #define __ASM            __asm                                      /*!&lt; asm keyword for GNU Compiler */
      |                            ^~~~~
src/cmsis/cmsis_gcc.h:190:3: note: in expansion of macro &#x27;__ASM&#x27;
  190 |   __ASM volatile (&quot;MSR msp, %0\n&quot; : : &quot;r&quot; (topOfMainStack) : &quot;sp&quot;);
      |   ^~~~~
make[1]: Leaving directory &#x27;/build/source/targets/stm32l432&#x27;
test -f solo.hex || false
make: *** [Makefile:46: firmware] Error 1</pre>
