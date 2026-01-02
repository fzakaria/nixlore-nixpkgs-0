From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: 1.6.6 -> 2.0.1
Date: Fri, 02 Jan 2026 06:38:52 +0000
Message-ID: <474730.c3704610453@nixpkgs.nixlore.dev>
In-Reply-To: <474730@nixpkgs.nixlore.dev>
References: <474730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474730#issuecomment-3704610453
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474730`
Commit: `a57484a5dd9830ea2705652400b55f10cfd10db0`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- ipscan (angryipscanner)
- biglybt
- dataexplorer
- swt
- tuxguitar

---

Error logs: `x86_64-linux`

swt
<pre>                 from os.h:60:
/nix/store/vx5qrqwr1600p7db7ahykcgqbakk7gzc-libx11-1.8.12-dev/include/X11/Xlib.h:2105:5: note: expected &#x27;int (*)(Display *, XEvent *, char *)&#x27; but argument is of type &#x27;int (*)(void)&#x27;
 2105 |     Bool (*) (
      |     ^
os.c: In function &#x27;Java_org_eclipse_swt_internal_gtk_OS_call__JJJJJ&#x27;:
os.c:10528:22: error: too many arguments to function &#x27;(jlong (*)(void))arg0&#x27;; expected 0, have 4
10528 |         rc = (jlong)((jlong (*)())arg0)(arg1, arg2, arg3, arg4);
      |                     ~^~~~~~~~~~~~~~~~~~ ~~~~
os.c: In function &#x27;Java_org_eclipse_swt_internal_gtk_OS_call__JJJJJJJ&#x27;:
os.c:10540:22: error: too many arguments to function &#x27;(jlong (*)(void))arg0&#x27;; expected 0, have 6
10540 |         rc = (jlong)((jlong (*)())arg0)(arg1, arg2, arg3, arg4, arg5, arg6);
      |                     ~^~~~~~~~~~~~~~~~~~ ~~~~
os.c: In function &#x27;Java_org_eclipse_swt_internal_gtk_OS_call__JJJJJJJJ&#x27;:
os.c:10552:22: error: too many arguments to function &#x27;(jlong (*)(void))arg0&#x27;; expected 0, have 7
10552 |         rc = (jlong)((jlong (*)())arg0)(arg1, arg2, arg3, arg4, arg5, arg6, arg7);
      |                     ~^~~~~~~~~~~~~~~~~~ ~~~~
make[1]: *** [make_linux.mak:145: os.o] Error 1
make[1]: Leaving directory &#x27;/build/source/library&#x27;
*** GTK3 Build failed, aborting further actions..
make: *** [makefile:16: gtk3] Error 2</pre>
