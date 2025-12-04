From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnet: modernize & make bashless
Date: Thu, 04 Dec 2025 15:34:29 +0000
Message-ID: <467210.c3612833317@nixpkgs.nixlore.dev>
In-Reply-To: <467210@nixpkgs.nixlore.dev>
References: <467210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467210#issuecomment-3612833317
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467210`
Commit: [`72c8a42eeef960167e93f9fb04c91ffdde7cd3ac`](https://github.com/NixOS/nixpkgs/commit/72c8a42eeef960167e93f9fb04c91ffdde7cd3ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72c8a42eeef960167e93f9fb04c91ffdde7cd3ac..pull/467210/head))
Merge: [`e48f03499e1a7964340efd5affe9dda6cb93271e`](https://github.com/NixOS/nixpkgs/commit/e48f03499e1a7964340efd5affe9dda6cb93271e)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19934072609

---
### `x86_64-linux`

  :x: 51 packages failed to build:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- arping
- arpoison
- buildah
- buildah.man
- cri-o
- cri-o.man
- criu
- criu.dev
- criu.man
- crun
- dsniff
- ettercap
- firewalk
- gvm-libs
- hci
- hercules-ci-agent
- krunvm
- libnet
- libnet.dev
- libnids
- netdiscover
- netsniff-ng
- openvas-scanner
- out-of-tree
- podman
- podman-desktop
- podman.man
- postgresql14Packages.pg-gvm
- postgresql15Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql17Packages.pg-gvm)
- postgresql18Packages.pg-gvm
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- rsyslog
- sh4d0wup
- ssldump
- sslsplit
- suricata
- syslogng
- syslogng.man
- tcptraceroute
- yersinia

---

Error logs: `x86_64-linux`

libnet
<pre>make[2]: Nothing to be done for &#x27;install-data-am&#x27;.
 /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p &#x27;/nix/store/zfcy90nsp7cpz2wa6hjaf13v9mhhc45y-libnet-1.3/bin&#x27;
 /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c libnet-config &#x27;/nix/store/zfcy90nsp7cpz2wa6hjaf13v9mhhc45y-libnet-1.3/bin&#x27;
 /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p &#x27;/nix/store/zfcy90nsp7cpz2wa6hjaf13v9mhhc45y-libnet-1.3/share/doc/libnet&#x27;
 /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 README.md ChangeLog.md LICENSE &#x27;/nix/store/zfcy90nsp7cpz2wa6hjaf13v9mhhc45y-libnet-1.3/share/doc/libnet&#x27;
 /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/mkdir -p &#x27;/nix/store/n5f3h5il36jmr9wcng2w67jna27k5yv6-libnet-1.3-dev/lib/pkgconfig&#x27;
 /nix/store/imad8dvhp77h0pjbckp6wvmnyhp8dpgg-coreutils-9.8/bin/install -c -m 644 libnet.pc &#x27;/nix/store/n5f3h5il36jmr9wcng2w67jna27k5yv6-libnet-1.3-dev/lib/pkgconfig&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Patching &#x27;/nix/store/n5f3h5il36jmr9wcng2w67jna27k5yv6-libnet-1.3-dev/lib/pkgconfig/libnet.pc&#x27; includedir to output /nix/store/n5f3h5il36jmr9wcng2w67jna27k5yv6-libnet-1.3-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/zfcy90nsp7cpz2wa6hjaf13v9mhhc45y-libnet-1.3
shrinking /nix/store/zfcy90nsp7cpz2wa6hjaf13v9mhhc45y-libnet-1.3/lib/libnet.so.9.0.0
checking for references to /build/ in /nix/store/zfcy90nsp7cpz2wa6hjaf13v9mhhc45y-libnet-1.3...
patching script interpreter paths in /nix/store/zfcy90nsp7cpz2wa6hjaf13v9mhhc45y-libnet-1.3
/nix/store/zfcy90nsp7cpz2wa6hjaf13v9mhhc45y-libnet-1.3/bin/libnet-config: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/sh&quot;
stripping (with command strip and flags -S -p) in  /nix/store/zfcy90nsp7cpz2wa6hjaf13v9mhhc45y-libnet-1.3/lib /nix/store/zfcy90nsp7cpz2wa6hjaf13v9mhhc45y-libnet-1.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/n5f3h5il36jmr9wcng2w67jna27k5yv6-libnet-1.3-dev
checking for references to /build/ in /nix/store/n5f3h5il36jmr9wcng2w67jna27k5yv6-libnet-1.3-dev...
patching script interpreter paths in /nix/store/n5f3h5il36jmr9wcng2w67jna27k5yv6-libnet-1.3-dev
stripping (with command strip and flags -S -p) in  /nix/store/n5f3h5il36jmr9wcng2w67jna27k5yv6-libnet-1.3-dev/lib</pre>

---
### `aarch64-linux`

  :x: 51 packages failed to build:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- arping
- arpoison
- buildah
- buildah.man
- cri-o
- cri-o.man
- criu
- criu.dev
- criu.man
- crun
- dsniff
- ettercap
- firewalk
- gvm-libs
- hci
- hercules-ci-agent
- krunvm
- libnet
- libnet.dev
- libnids
- netdiscover
- netsniff-ng
- openvas-scanner
- out-of-tree
- podman
- podman-desktop
- podman.man
- postgresql14Packages.pg-gvm
- postgresql15Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql17Packages.pg-gvm)
- postgresql18Packages.pg-gvm
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- rsyslog
- sh4d0wup
- ssldump
- sslsplit
- suricata
- syslogng
- syslogng.man
- tcptraceroute
- yersinia

---

Error logs: `aarch64-linux`

libnet
<pre>make[2]: Nothing to be done for &#x27;install-data-am&#x27;.
 /nix/store/d9jxdwalyr5qzmyz9m5avmzn7w40h7iy-coreutils-9.8/bin/mkdir -p &#x27;/nix/store/iml77v9l5mhalirqm5av0yck6ik3d73i-libnet-1.3/bin&#x27;
 /nix/store/d9jxdwalyr5qzmyz9m5avmzn7w40h7iy-coreutils-9.8/bin/install -c libnet-config &#x27;/nix/store/iml77v9l5mhalirqm5av0yck6ik3d73i-libnet-1.3/bin&#x27;
 /nix/store/d9jxdwalyr5qzmyz9m5avmzn7w40h7iy-coreutils-9.8/bin/mkdir -p &#x27;/nix/store/iml77v9l5mhalirqm5av0yck6ik3d73i-libnet-1.3/share/doc/libnet&#x27;
 /nix/store/d9jxdwalyr5qzmyz9m5avmzn7w40h7iy-coreutils-9.8/bin/install -c -m 644 README.md ChangeLog.md LICENSE &#x27;/nix/store/iml77v9l5mhalirqm5av0yck6ik3d73i-libnet-1.3/share/doc/libnet&#x27;
 /nix/store/d9jxdwalyr5qzmyz9m5avmzn7w40h7iy-coreutils-9.8/bin/mkdir -p &#x27;/nix/store/pr46hkhawxm52c59wk7qfd6hlmw31lxr-libnet-1.3-dev/lib/pkgconfig&#x27;
 /nix/store/d9jxdwalyr5qzmyz9m5avmzn7w40h7iy-coreutils-9.8/bin/install -c -m 644 libnet.pc &#x27;/nix/store/pr46hkhawxm52c59wk7qfd6hlmw31lxr-libnet-1.3-dev/lib/pkgconfig&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Patching &#x27;/nix/store/pr46hkhawxm52c59wk7qfd6hlmw31lxr-libnet-1.3-dev/lib/pkgconfig/libnet.pc&#x27; includedir to output /nix/store/pr46hkhawxm52c59wk7qfd6hlmw31lxr-libnet-1.3-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/iml77v9l5mhalirqm5av0yck6ik3d73i-libnet-1.3
shrinking /nix/store/iml77v9l5mhalirqm5av0yck6ik3d73i-libnet-1.3/lib/libnet.so.9.0.0
checking for references to /build/ in /nix/store/iml77v9l5mhalirqm5av0yck6ik3d73i-libnet-1.3...
patching script interpreter paths in /nix/store/iml77v9l5mhalirqm5av0yck6ik3d73i-libnet-1.3
/nix/store/iml77v9l5mhalirqm5av0yck6ik3d73i-libnet-1.3/bin/libnet-config: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/sh&quot;
stripping (with command strip and flags -S -p) in  /nix/store/iml77v9l5mhalirqm5av0yck6ik3d73i-libnet-1.3/lib /nix/store/iml77v9l5mhalirqm5av0yck6ik3d73i-libnet-1.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/pr46hkhawxm52c59wk7qfd6hlmw31lxr-libnet-1.3-dev
checking for references to /build/ in /nix/store/pr46hkhawxm52c59wk7qfd6hlmw31lxr-libnet-1.3-dev...
patching script interpreter paths in /nix/store/pr46hkhawxm52c59wk7qfd6hlmw31lxr-libnet-1.3-dev
stripping (with command strip and flags -S -p) in  /nix/store/pr46hkhawxm52c59wk7qfd6hlmw31lxr-libnet-1.3-dev/lib</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 9 packages failed to build:

- arping
- arpoison
- ettercap
- libnet
- libnet.dev
- netdiscover
- ssldump
- sslsplit
- tcptraceroute

---

Error logs: `x86_64-darwin`

libnet
<pre>  CC       libnet_cq.lo
  CC       libnet_crc.lo
  CC       libnet_error.lo
  CC       libnet_if_addr.lo
  CC       libnet_init.lo
  CC       libnet_internal.lo
  CC       libnet_pblock.lo
  CC       libnet_port_list.lo
  CC       libnet_prand.lo
  CC       libnet_raw.lo
  CC       libnet_resolve.lo
  CC       libnet_version.lo
  CC       libnet_write.lo
  CC       libnet_link_win32.lo
libnet_link_win32.c:36:10: fatal error: &#x27;winsock2.h&#x27; file not found
   36 | #include &lt;winsock2.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
make[1]: *** [Makefile:550: libnet_link_win32.lo] Error 1
make: *** [Makefile:558: all-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 9 packages failed to build:

- arping
- arpoison
- ettercap
- libnet
- libnet.dev
- netdiscover
- ssldump
- sslsplit
- tcptraceroute

---

Error logs: `aarch64-darwin`

libnet
<pre>  CC       libnet_cq.lo
  CC       libnet_crc.lo
  CC       libnet_error.lo
  CC       libnet_if_addr.lo
  CC       libnet_init.lo
  CC       libnet_internal.lo
  CC       libnet_pblock.lo
  CC       libnet_port_list.lo
  CC       libnet_prand.lo
  CC       libnet_raw.lo
  CC       libnet_resolve.lo
  CC       libnet_version.lo
  CC       libnet_write.lo
  CC       libnet_link_win32.lo
libnet_link_win32.c:36:10: fatal error: &#x27;winsock2.h&#x27; file not found
   36 | #include &lt;winsock2.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
make[1]: *** [Makefile:550: libnet_link_win32.lo] Error 1
make: *** [Makefile:558: all-recursive] Error 1</pre>
