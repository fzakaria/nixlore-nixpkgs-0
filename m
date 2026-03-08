From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.xpadneo: 0.9.8 -> 0.10.0 -> 0.10.1
Date: Sun, 08 Mar 2026 17:26:53 +0000
Message-ID: <497943.c4019612906@nixpkgs.nixlore.dev>
In-Reply-To: <497943@nixpkgs.nixlore.dev>
References: <497943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497943#issuecomment-4019612906
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497943`
Commit: [`f704ec835eae9023496b1a05e312e2c34221d96e`](https://github.com/NixOS/nixpkgs/commit/f704ec835eae9023496b1a05e312e2c34221d96e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f704ec835eae9023496b1a05e312e2c34221d96e..pull/497943/head))
Merge: [`34f5d8bec194bd12411526a84c9dfbb9afc85543`](https://github.com/NixOS/nixpkgs/commit/34f5d8bec194bd12411526a84c9dfbb9afc85543)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22825957358

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.xpadneo
- linuxKernel.packages.linux_5_15.xpadneo

  :white_check_mark: 10 packages built:

- linuxKernel.packages.linux_6_1.xpadneo
- linuxKernel.packages.linux_6_12.xpadneo
- linuxKernel.packages.linux_hardened.xpadneo (linuxKernel.packages.linux_6_12_hardened.xpadneo)
- linuxPackages.xpadneo (linuxKernel.packages.linux_6_18.xpadneo)
- linuxPackages_latest.xpadneo (linuxKernel.packages.linux_6_19.xpadneo)
- linuxKernel.packages.linux_6_6.xpadneo
- linuxPackages_lqx.xpadneo (linuxKernel.packages.linux_lqx.xpadneo)
- linuxPackages_xanmod.xpadneo (linuxKernel.packages.linux_xanmod.xpadneo)
- linuxPackages_xanmod_latest.xpadneo (linuxKernel.packages.linux_xanmod_latest.xpadneo, linuxPackages_xanmod_stable.xpadneo)
- linuxPackages_zen.xpadneo (linuxKernel.packages.linux_zen.xpadneo)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.xpadneo
<pre>  CC [M]  /build/source/hid-xpadneo/src/xpadneo/power.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/quirks.o
/build/source/hid-xpadneo/src/xpadneo/quirks.c: In function &#x27;xpadneo_quirks_init&#x27;:
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:9: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
   72 |         for (int i = 0; i &lt; ARRAY_SIZE(quirks); i++) {
      |         ^~~
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:9: note: use option &#x27;-std=c99&#x27;, &#x27;-std=gnu99&#x27;, &#x27;-std=c11&#x27; or &#x27;-std=gnu11&#x27; to compile your code
/build/source/hid-xpadneo/src/xpadneo/quirks.c:83:18: error: redefinition of &#x27;i&#x27;
   83 |         for (int i = 0; i &lt; param_quirks.nargs; i++) {
      |                  ^
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:18: note: previous definition of &#x27;i&#x27; with type &#x27;int&#x27;
   72 |         for (int i = 0; i &lt; ARRAY_SIZE(quirks); i++) {
      |                  ^
/build/source/hid-xpadneo/src/xpadneo/quirks.c:83:9: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
   83 |         for (int i = 0; i &lt; param_quirks.nargs; i++) {
      |         ^~~
make[2]: *** [/nix/store/w2gymfgamhg5pg06wjj9dch4myfbm15i-linux-5.10.252-dev/lib/modules/5.10.252/source/scripts/Makefile.build:286: /build/source/hid-xpadneo/src/xpadneo/quirks.o] Error 1
make[1]: *** [/nix/store/w2gymfgamhg5pg06wjj9dch4myfbm15i-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:1853: /build/source/hid-xpadneo/src] Error 2
make: *** [/nix/store/w2gymfgamhg5pg06wjj9dch4myfbm15i-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:192: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/w2gymfgamhg5pg06wjj9dch4myfbm15i-linux-5.10.252-dev/lib/modules/5.10.252/build&#x27;</pre>

linuxKernel.packages.linux_5_15.xpadneo
<pre>  CC [M]  /build/source/hid-xpadneo/src/xpadneo/mouse.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/power.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/quirks.o
/build/source/hid-xpadneo/src/xpadneo/quirks.c: In function &#x27;xpadneo_quirks_init&#x27;:
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:9: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
   72 |         for (int i = 0; i &lt; ARRAY_SIZE(quirks); i++) {
      |         ^~~
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:9: note: use option &#x27;-std=c99&#x27;, &#x27;-std=gnu99&#x27;, &#x27;-std=c11&#x27; or &#x27;-std=gnu11&#x27; to compile your code
/build/source/hid-xpadneo/src/xpadneo/quirks.c:83:18: error: redefinition of &#x27;i&#x27;
   83 |         for (int i = 0; i &lt; param_quirks.nargs; i++) {
      |                  ^
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:18: note: previous definition of &#x27;i&#x27; with type &#x27;int&#x27;
   72 |         for (int i = 0; i &lt; ARRAY_SIZE(quirks); i++) {
      |                  ^
/build/source/hid-xpadneo/src/xpadneo/quirks.c:83:9: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
   83 |         for (int i = 0; i &lt; param_quirks.nargs; i++) {
      |         ^~~
make[1]: *** [/nix/store/4grc0q7r3hk3qazrajj4wvc2z6jfg53m-linux-5.15.202-dev/lib/modules/5.15.202/source/scripts/Makefile.build:289: /build/source/hid-xpadneo/src/xpadneo/quirks.o] Error 1
make: *** [/nix/store/4grc0q7r3hk3qazrajj4wvc2z6jfg53m-linux-5.15.202-dev/lib/modules/5.15.202/source/Makefile:1924: /build/source/hid-xpadneo/src] Error 2
make: Leaving directory &#x27;/nix/store/4grc0q7r3hk3qazrajj4wvc2z6jfg53m-linux-5.15.202-dev/lib/modules/5.15.202/build&#x27;</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.xpadneo
- linuxKernel.packages.linux_5_15.xpadneo

  :white_check_mark: 6 packages built:

- linuxKernel.packages.linux_6_1.xpadneo
- linuxKernel.packages.linux_6_12.xpadneo
- linuxKernel.packages.linux_hardened.xpadneo (linuxKernel.packages.linux_6_12_hardened.xpadneo)
- linuxPackages.xpadneo (linuxKernel.packages.linux_6_18.xpadneo)
- linuxPackages_latest.xpadneo (linuxKernel.packages.linux_6_19.xpadneo)
- linuxKernel.packages.linux_6_6.xpadneo

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.xpadneo
<pre>  CC [M]  /build/source/hid-xpadneo/src/xpadneo/power.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/quirks.o
/build/source/hid-xpadneo/src/xpadneo/quirks.c: In function &#x27;xpadneo_quirks_init&#x27;:
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:9: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
   72 |         for (int i = 0; i &lt; ARRAY_SIZE(quirks); i++) {
      |         ^~~
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:9: note: use option &#x27;-std=c99&#x27;, &#x27;-std=gnu99&#x27;, &#x27;-std=c11&#x27; or &#x27;-std=gnu11&#x27; to compile your code
/build/source/hid-xpadneo/src/xpadneo/quirks.c:83:18: error: redefinition of &#x27;i&#x27;
   83 |         for (int i = 0; i &lt; param_quirks.nargs; i++) {
      |                  ^
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:18: note: previous definition of &#x27;i&#x27; with type &#x27;int&#x27;
   72 |         for (int i = 0; i &lt; ARRAY_SIZE(quirks); i++) {
      |                  ^
/build/source/hid-xpadneo/src/xpadneo/quirks.c:83:9: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
   83 |         for (int i = 0; i &lt; param_quirks.nargs; i++) {
      |         ^~~
make[2]: *** [/nix/store/sn1dv1l6lb706bacz61y6dg490lbph51-linux-5.10.252-dev/lib/modules/5.10.252/source/scripts/Makefile.build:286: /build/source/hid-xpadneo/src/xpadneo/quirks.o] Error 1
make[1]: *** [/nix/store/sn1dv1l6lb706bacz61y6dg490lbph51-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:1853: /build/source/hid-xpadneo/src] Error 2
make: *** [/nix/store/sn1dv1l6lb706bacz61y6dg490lbph51-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:192: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/sn1dv1l6lb706bacz61y6dg490lbph51-linux-5.10.252-dev/lib/modules/5.10.252/build&#x27;</pre>

linuxKernel.packages.linux_5_15.xpadneo
<pre>  CC [M]  /build/source/hid-xpadneo/src/xpadneo/mouse.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/power.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/quirks.o
/build/source/hid-xpadneo/src/xpadneo/quirks.c: In function &#x27;xpadneo_quirks_init&#x27;:
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:9: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
   72 |         for (int i = 0; i &lt; ARRAY_SIZE(quirks); i++) {
      |         ^~~
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:9: note: use option &#x27;-std=c99&#x27;, &#x27;-std=gnu99&#x27;, &#x27;-std=c11&#x27; or &#x27;-std=gnu11&#x27; to compile your code
/build/source/hid-xpadneo/src/xpadneo/quirks.c:83:18: error: redefinition of &#x27;i&#x27;
   83 |         for (int i = 0; i &lt; param_quirks.nargs; i++) {
      |                  ^
/build/source/hid-xpadneo/src/xpadneo/quirks.c:72:18: note: previous definition of &#x27;i&#x27; with type &#x27;int&#x27;
   72 |         for (int i = 0; i &lt; ARRAY_SIZE(quirks); i++) {
      |                  ^
/build/source/hid-xpadneo/src/xpadneo/quirks.c:83:9: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
   83 |         for (int i = 0; i &lt; param_quirks.nargs; i++) {
      |         ^~~
make[1]: *** [/nix/store/dxl3sswhl2jbw6shsp4qm7dknadiz9b3-linux-5.15.202-dev/lib/modules/5.15.202/source/scripts/Makefile.build:289: /build/source/hid-xpadneo/src/xpadneo/quirks.o] Error 1
make: *** [/nix/store/dxl3sswhl2jbw6shsp4qm7dknadiz9b3-linux-5.15.202-dev/lib/modules/5.15.202/source/Makefile:1924: /build/source/hid-xpadneo/src] Error 2
make: Leaving directory &#x27;/nix/store/dxl3sswhl2jbw6shsp4qm7dknadiz9b3-linux-5.15.202-dev/lib/modules/5.15.202/build&#x27;</pre>
