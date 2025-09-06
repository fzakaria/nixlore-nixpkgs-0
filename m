From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odhcp6c: init at 0-unstable-2025-02-06
Date: Sat, 06 Sep 2025 16:19:04 +0000
Message-ID: <440702.c3262532188@nixpkgs.nixlore.dev>
In-Reply-To: <440702@nixpkgs.nixlore.dev>
References: <440702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440702#issuecomment-3262532188
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440702`
Commit: [`860a32c2fbe93830cadac78ebd74ba5e9cc921dc`](https://github.com/NixOS/nixpkgs/commit/860a32c2fbe93830cadac78ebd74ba5e9cc921dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/860a32c2fbe93830cadac78ebd74ba5e9cc921dc..pull/440702/head))
Merge: [`c937fd5bbbda461a936aaec9a12e07fcd024ff57`](https://github.com/NixOS/nixpkgs/commit/c937fd5bbbda461a936aaec9a12e07fcd024ff57)

Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/17516691337

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- odhcp6c

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- odhcp6c

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- odhcp6c

---

Error logs: `x86_64-darwin`

odhcp6c
<pre>   47 |                 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x02}}}
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-build-odhcp6c-0-unstable-2025-02-06.drv-23531-259791436/odhcp6c-8aa8b70/src/dhcpv6.c:589:6: error: too many braces around scalar initializer [-Werror,-Wmany-braces-around-scalar-init]
  589 |                 0, ALL_DHCPV6_RELAYS, ifindex};
      |                    ^~~~~~~~~~~~~~~~~
/nix/build/nix-build-odhcp6c-0-unstable-2025-02-06.drv-23531-259791436/odhcp6c-8aa8b70/src/dhcpv6.c:46:29: note: expanded from macro &#x27;ALL_DHCPV6_RELAYS&#x27;
   46 | #define ALL_DHCPV6_RELAYS {{{0xff, 0x02, 0x00make[2]: *** [CMakeFiles/odhcp6c.dir/build.make:79: CMakeFiles/odhcp6c.dir/src/odhcp6c.c.o] Error 1
, 0x00, 0x00, 0x00, 0x00, 0x00,\
      |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   47 |                 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x02}}}
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-build-odhcp6c-0-unstable-2025-02-06.drv-23531-259791436/odhcp6c-8aa8b70/src/dhcpv6.c:589:25: error: suggest braces around initialization of subobject [-Werror,-Wmissing-braces]
  589 |                 0, ALL_DHCPV6_RELAYS, ifindex};
      |                                       ^~~~~~~
      |                                       {      }
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [CMakeFiles/odhcp6c.dir/build.make:93: CMakeFiles/odhcp6c.dir/src/dhcpv6.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/odhcp6c.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- odhcp6c

---

Error logs: `aarch64-darwin`

odhcp6c
<pre>      |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   47 |                 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x02}}}
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-build-odhcp6c-0-unstable-2025-02-06.drv-5491-3884411208/odhcp6c-8aa8b70/src/dhcpv6.c:589:6: error: too many braces around scalar initializer [-Werror,-Wmany-braces-around-scalar-init]
  589 |                 0, ALL_DHCPV6_RELAYS, ifindex};
      |                    ^~~~~~~~~~~~~~~~~
/nix/build/nix-build-odhcp6c-0-unstable-2025-02-06.drv-5491-3884411208/odhcp6c-8aa8b70/src/dhcpv6.c:46:29: note: expanded from macro &#x27;ALL_DHCPV6_RELAYS&#x27;
   46 | #define ALL_DHCPV6_RELAYS {{{0xff, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,\
      |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   47 |                 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x02}}}
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-build-odhcp6c-0-unstable-2025-02-06.drv-5491-3884411208/odhcp6c-8aa8b70/src/dhcpv6.c:589:25: error: suggest braces around initialization of subobject [-Werror,-Wmissing-braces]
  589 |                 0, ALL_DHCPV6_RELAYS, ifindex};
      |                                       ^~~~~~~
      |                                       {      }
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [CMakeFiles/odhcp6c.dir/build.make:93: CMakeFiles/odhcp6c.dir/src/dhcpv6.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/odhcp6c.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
