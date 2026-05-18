From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_hpn: 10.2p1 -> 10.3p1
Date: Mon, 18 May 2026 19:07:41 +0000
Message-ID: <513862.c4481027053@nixpkgs.nixlore.dev>
In-Reply-To: <513862@nixpkgs.nixlore.dev>
References: <513862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513862#issuecomment-4481027053
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513862`
Commit: `47890891d5761993d0d6ae451f360c24358962f4`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openssh_hpn

  :white_check_mark: 1 package built:

- openssh_hpnWithKerberos

---

openssh_hpn
<pre>defines.h:604:10: note: macro &#x27;__nonnull__&#x27; defined here
  604 | # define __nonnull__(x)
      |          ^~~~~~~~~~~
make[1]: *** [Makefile:108: bcrypt_pbkdf.o] Error 1
In file included from sshkey.c:49:
/nix/store/qkmcrkn6shfg8jn7d6ifsl9piybr4ffk-glibc-2.42-61-dev/include/time.h:102:52: error: macro &#x27;__nonnull__&#x27; passed 3 arguments, but takes just 1
  102 |                         __THROW __nonnull((1, 3, 4));
      |                                                    ^
defines.h:604:10: note: macro &#x27;__nonnull__&#x27; defined here
  604 | # define __nonnull__(x)
      |          ^~~~~~~~~~~
make: *** [Makefile:211: rijndael.o] Error 1
make: *** [Makefile:211: authfile.o] Error 1
make[1]: *** [Makefile:108: port-prngd.o] Error 1
make: *** [Makefile:211: umac.o] Error 1
make: *** [Makefile:211: sshkey.o] Error 1
make: *** [Makefile:211: misc.o] Error 1
make[1]: *** [Makefile:108: getrrsetbyname-ldns.o] Error 1
make[1]: Leaving directory &#x27;/build/openssh-10.3p1/openbsd-compat&#x27;
make: *** [Makefile:215: openbsd-compat/libopenbsd-compat.a] Error 2</pre>
