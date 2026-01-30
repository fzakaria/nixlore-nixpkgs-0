From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screen: split man & info outputs
Date: Fri, 30 Jan 2026 14:10:37 +0000
Message-ID: <485327.c3823971380@nixpkgs.nixlore.dev>
In-Reply-To: <485327@nixpkgs.nixlore.dev>
References: <485327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485327#issuecomment-3823971380
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485327`
Commit: [`d11b5674d6ca3d6fa0061ee87b07302e394b1541`](https://github.com/NixOS/nixpkgs/commit/d11b5674d6ca3d6fa0061ee87b07302e394b1541) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d11b5674d6ca3d6fa0061ee87b07302e394b1541..pull/485327/head))
Merge: [`31285f62a7d33f8b033453da5f888823e28a9382`](https://github.com/NixOS/nixpkgs/commit/31285f62a7d33f8b033453da5f888823e28a9382)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21518299986

---
### `x86_64-linux`

  :x: 1 package failed to build:

- apt-dater

  :white_check_mark: 4 packages built:

- byobu
- screen
- screen.info
- screen.man

---

Error logs: `x86_64-linux`

apt-dater
<pre>      |                  |
      |                  void (*)(void)
In file included from /nix/store/50fnfi2484nn8dzbh7ric41a96ml3581-glib-2.86.3-dev/include/glib-2.0/glib/gbacktrace.h:38,
                 from /nix/store/50fnfi2484nn8dzbh7ric41a96ml3581-glib-2.86.3-dev/include/glib-2.0/glib.h:36,
                 from apt-dater.h:41,
                 from sighandler.c:25:
/nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/signal.h:88:57: note: expected &#x27;__sighandler_t&#x27; {aka &#x27;void (*)(int)&#x27;} but argument is of type &#x27;void (*)(void)&#x27;
   88 | extern __sighandler_t signal (int __sig, __sighandler_t __handler)
      |                                          ~~~~~~~~~~~~~~~^~~~~~~~~
sighandler.c:59:13: note: &#x27;sigtermSigHandler&#x27; declared here
   59 | static void sigtermSigHandler() {
      |             ^~~~~~~~~~~~~~~~~
/nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/signal.h:72:16: note: &#x27;__sighandler_t&#x27; declared here
   72 | typedef void (*__sighandler_t) (int);
      |                ^~~~~~~~~~~~~~
make[2]: *** [Makefile:529: sighandler.o] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:433: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:372: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- apt-dater

  :white_check_mark: 4 packages built:

- byobu
- screen
- screen.info
- screen.man

---

Error logs: `aarch64-linux`

apt-dater
<pre>      |                  |
      |                  void (*)(void)
In file included from /nix/store/q4i9680bbzb5jcnr2c8ld3lirw8n6bqk-glib-2.86.3-dev/include/glib-2.0/glib/gbacktrace.h:38,
                 from /nix/store/q4i9680bbzb5jcnr2c8ld3lirw8n6bqk-glib-2.86.3-dev/include/glib-2.0/glib.h:36,
                 from apt-dater.h:41,
                 from sighandler.c:25:
/nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/signal.h:88:57: note: expected &#x27;__sighandler_t&#x27; {aka &#x27;void (*)(int)&#x27;} but argument is of type &#x27;void (*)(void)&#x27;
   88 | extern __sighandler_t signal (int __sig, __sighandler_t __handler)
      |                                          ~~~~~~~~~~~~~~~^~~~~~~~~
sighandler.c:59:13: note: &#x27;sigtermSigHandler&#x27; declared here
   59 | static void sigtermSigHandler() {
      |             ^~~~~~~~~~~~~~~~~
/nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/signal.h:72:16: note: &#x27;__sighandler_t&#x27; declared here
   72 | typedef void (*__sighandler_t) (int);
      |                ^~~~~~~~~~~~~~
make[2]: *** [Makefile:529: sighandler.o] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:433: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:372: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- apt-dater
- byobu
- screen
- screen.info
- screen.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- apt-dater
- byobu
- screen
- screen.info
- screen.man
