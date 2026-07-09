From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scenefx: split into scenefx_0_4 and scenefx_0_5, update mango and swayfx
Date: Thu, 09 Jul 2026 13:31:40 +0000
Message-ID: <539969.c4925551819@nixpkgs.nixlore.dev>
In-Reply-To: <539969@nixpkgs.nixlore.dev>
References: <539969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539969#issuecomment-4925551819
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539969`
Commit: `0aaf885921e3384de5fb6e6575bdaf4ff6a63d86`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- mango
- swayfx
- swayfx-unwrapped

  :white_check_mark: 1 package built:

- scenefx

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- mango
- swayfx
- swayfx-unwrapped

  :white_check_mark: 1 package built:

- scenefx

---

mango
<pre>Host machine cpu family: x86_64
Host machine cpu: x86_64
Program wayland-scanner found: YES (/nix/store/7zcpywbkgw2gx9k0sy3285awbiwg51ci-wayland-scanner-1.25.0-bin/bin/wayland-scanner)
Found pkg-config: YES (/nix/store/sn8r7j6q1js540y5briylnb62203zxq5-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency wayland-protocols found: YES 1.49
Library m found: YES
Run-time dependency xcb found: YES 1.17.0
Run-time dependency xcb-icccm found: YES 0.4.2
Run-time dependency wayland-server found: YES 1.25.0
Run-time dependency wlroots-0.19 found: YES 0.19.3
Run-time dependency xkbcommon found: YES 1.13.2
Run-time dependency libinput found: YES 1.31.3
Run-time dependency wayland-client found: YES 1.25.0
Run-time dependency libpcre2-8 found: YES 10.46
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency scenefx-0.4 found: NO (tried pkgconfig)
meson.build:37:17: ERROR: Dependency &quot;scenefx-0.4&quot; not found, tried pkgconfig
A full log can be found at /build/source/build/meson-logs/meson-log.txt
[nixbuild.net] Build 10407174 finished in 6 seconds with status &#x27;build_failed&#x27;. Max memory usage was 0.6 of 7.0 GB. Average CPU utilization was 34% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/10407174?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCCByINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg58js3gYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEIaa-wQSJAgAEiAyY_ituoLNtJAnSl1_XRh9e18p5MdsSktj1SGMBR93LRpArDKIlKigwl8Sp93Ed5-c_K9rpJkvOlodAxzex5WO595bHGEie_LkH-G8Yd4s2dTzkLaMuOm5uhk4yBgvS1LcASIiCiCMGsg6s2QwWYicNe9KqRNB3C6qCKWZxB3kbrR9hsEeOg==</pre>

swayfx-unwrapped
<pre>Version: 1.10.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: sway
Project version: 0.5.3
C compiler for the host machine: gcc (gcc 15.2.0 &quot;gcc (GCC) 15.2.0&quot;)
C linker for the host machine: gcc ld.bfd 2.46
Host machine cpu family: x86_64
Host machine cpu: x86_64
Attempted to resolve subproject without subprojects directory present.
Subproject scenefx is buildable: NO (disabling)
Found pkg-config: YES (/nix/store/sn8r7j6q1js540y5briylnb62203zxq5-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency scenefx-0.4 found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency scenefx-0.4
meson.build:47:10: ERROR: Subproject &quot;subprojects/scenefx&quot; required but not found.
A full log can be found at /build/source/build/meson-logs/meson-log.txt
[nixbuild.net] Build 10407175 finished in 4 seconds with status &#x27;build_failed&#x27;. Max memory usage was 0.5 of 0.8 GB. Average CPU utilization was 6% of 8 CPUs. See this link for more details and logs: https://nixbuild.net/builds/10407175?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCCByINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg58js3gYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEIea-wQSJAgAEiA-91ZM-NjLAJTVIdq-QQHcN7GI0zwVdJyLndq1grtLxhpAHg0S1SXCi9fWapcA2d3eaKWvYpNx_YeZM3Z3wSYi-rRfnep1yFjKK7cdIuIc0h7d4PhlNWvoEhsF2CbciazQDyIiCiDo0Wh5SLgyv980n1rSH9_NbX5y-LCGYP5f85ddfT5mVw==</pre>

---

mango
<pre>Host machine cpu: aarch64
Program wayland-scanner found: YES (/nix/store/yvzy28jgsxqgdq0835v9czqq8jc3g717-wayland-scanner-1.25.0-bin/bin/wayland-scanner)
Found pkg-config: YES (/nix/store/9jdbfz9c7mn4d9xxda18k0x3fybw6ilh-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency wayland-protocols found: YES 1.49
Library m found: YES
Run-time dependency xcb found: YES 1.17.0
Run-time dependency xcb-icccm found: YES 0.4.2
Run-time dependency wayland-server found: YES 1.25.0
Run-time dependency wlroots-0.19 found: YES 0.19.3
Run-time dependency xkbcommon found: YES 1.13.2
Run-time dependency libinput found: YES 1.31.3
Run-time dependency wayland-client found: YES 1.25.0
Run-time dependency libpcre2-8 found: YES 10.46
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency scenefx-0.4 found: NO (tried pkgconfig)

meson.build:37:17: ERROR: Dependency &quot;scenefx-0.4&quot; not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>

swayfx-unwrapped
<pre>Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: sway
Project version: 0.5.3
C compiler for the host machine: gcc (gcc 15.2.0 &quot;gcc (GCC) 15.2.0&quot;)
C linker for the host machine: gcc ld.bfd 2.46
Host machine cpu family: aarch64
Host machine cpu: aarch64
Attempted to resolve subproject without subprojects directory present.
Subproject scenefx is buildable: NO (disabling)
Found pkg-config: YES (/nix/store/9jdbfz9c7mn4d9xxda18k0x3fybw6ilh-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency scenefx-0.4 found: NO (tried pkgconfig and cmake)
Looking for a fallback subproject for the dependency scenefx-0.4

meson.build:47:10: ERROR: Subproject &quot;subprojects/scenefx&quot; required but not found.

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>
