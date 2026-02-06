From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a2ps: 4.15.7 -> 4.15.8
Date: Fri, 06 Feb 2026 17:44:34 +0000
Message-ID: <467962.c3861786635@nixpkgs.nixlore.dev>
In-Reply-To: <467962@nixpkgs.nixlore.dev>
References: <467962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467962#issuecomment-3861786635
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467962`
Commit: `8c5fb334dfb7c9d96b624453ed7285f69e67a53b`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- a2ps

---

Error logs: `aarch64-darwin`

a2ps
<pre>      |                                       ^
./error.h:506:39: note: expanded from macro &#x27;error&#x27;
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |                                       ^
./error.h:446:51: note: expanded from macro &#x27;__gl_error_call&#x27;
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |                                                   ^
./error.h:431:26: note: expanded from macro &#x27;__gl_error_call1&#x27;
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
4 errors generated.
make[4]: *** [Makefile:2951: libgnu_la-openat-die.lo] Error 1
make[4]: Leaving directory &#x27;/nix/var/nix/builds/nix-62814-3655800202/a2ps-4.15.8/lib&#x27;
make[3]: *** [Makefile:3367: all-recursive] Error 1
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-62814-3655800202/a2ps-4.15.8/lib&#x27;
make[2]: *** [Makefile:2309: all] Error 2
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-62814-3655800202/a2ps-4.15.8/lib&#x27;
make[1]: *** [Makefile:1836: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-62814-3655800202/a2ps-4.15.8&#x27;
make: *** [Makefile:1768: all] Error 2</pre>
