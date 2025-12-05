From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnet: modernize & make bashless
Date: Fri, 05 Dec 2025 02:31:47 +0000
Message-ID: <467210.c3615064977@nixpkgs.nixlore.dev>
In-Reply-To: <467210@nixpkgs.nixlore.dev>
References: <467210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467210#issuecomment-3615064977
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467210`
Commit: [`2cc4c0f386abe2eba7e9167d54ad3220518b5f0c`](https://github.com/NixOS/nixpkgs/commit/2cc4c0f386abe2eba7e9167d54ad3220518b5f0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cc4c0f386abe2eba7e9167d54ad3220518b5f0c..pull/467210/head))
Merge: [`71fd24268694397bc8565339f5eb156b1f526dca`](https://github.com/NixOS/nixpkgs/commit/71fd24268694397bc8565339f5eb156b1f526dca)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19950191934

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dsniff

  :white_check_mark: 50 packages built:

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
- ettercap
- firewalk
- gvm-libs
- hci
- hercules-ci-agent
- krunvm
- libnet
- libnet.lib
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
### `aarch64-linux`

  :x: 1 package failed to build:

- dsniff

  :white_check_mark: 50 packages built:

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
- ettercap
- firewalk
- gvm-libs
- hci
- hercules-ci-agent
- krunvm
- libnet
- libnet.lib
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
### `x86_64-darwin` (sandbox = relaxed)

  :x: 9 packages failed to build:

- arping
- arpoison
- ettercap
- libnet
- libnet.lib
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
- libnet.lib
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
