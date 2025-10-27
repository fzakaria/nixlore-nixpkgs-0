From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pointcloud: init at 1.2.5
Date: Mon, 27 Oct 2025 11:15:38 +0000
Message-ID: <454969.c3450764421@nixpkgs.nixlore.dev>
In-Reply-To: <454969@nixpkgs.nixlore.dev>
References: <454969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454969#issuecomment-3450764421
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454969`
Commit: `637b0690613a3687b99cc551b28db9bec0127234`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- postgresql13Packages.pointcloud
- postgresql13Packages.pointcloud.man
- postgresql14Packages.pointcloud
- postgresql14Packages.pointcloud.man
- postgresql15Packages.pointcloud
- postgresql15Packages.pointcloud.man
- postgresql16Packages.pointcloud
- postgresql16Packages.pointcloud.man
- postgresqlPackages.pointcloud (postgresql17Packages.pointcloud)
- postgresqlPackages.pointcloud.man (postgresql17Packages.pointcloud.man)
- postgresql18Packages.pointcloud
- postgresql18Packages.pointcloud.man

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- postgresql13Packages.pointcloud
- postgresql13Packages.pointcloud.man
- postgresql14Packages.pointcloud
- postgresql14Packages.pointcloud.man
- postgresql15Packages.pointcloud
- postgresql15Packages.pointcloud.man
- postgresql16Packages.pointcloud
- postgresql16Packages.pointcloud.man
- postgresqlPackages.pointcloud (postgresql17Packages.pointcloud)
- postgresqlPackages.pointcloud.man (postgresql17Packages.pointcloud.man)
- postgresql18Packages.pointcloud
- postgresql18Packages.pointcloud.man

---
### `x86_64-darwin`

  :x: 12 packages failed to build:

- postgresql13Packages.pointcloud
- postgresql13Packages.pointcloud.man
- postgresql14Packages.pointcloud
- postgresql14Packages.pointcloud.man
- postgresql15Packages.pointcloud
- postgresql15Packages.pointcloud.man
- postgresql16Packages.pointcloud
- postgresql16Packages.pointcloud.man
- postgresqlPackages.pointcloud (postgresql17Packages.pointcloud)
- postgresqlPackages.pointcloud.man (postgresql17Packages.pointcloud.man)
- postgresql18Packages.pointcloud
- postgresql18Packages.pointcloud.man

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- postgresql13Packages.pointcloud
- postgresql13Packages.pointcloud.man
- postgresql14Packages.pointcloud
- postgresql14Packages.pointcloud.man
- postgresql15Packages.pointcloud
- postgresql15Packages.pointcloud.man
- postgresql16Packages.pointcloud
- postgresql16Packages.pointcloud.man
- postgresqlPackages.pointcloud (postgresql17Packages.pointcloud)
- postgresqlPackages.pointcloud.man (postgresql17Packages.pointcloud.man)
- postgresql18Packages.pointcloud
- postgresql18Packages.pointcloud.man

---

Error logs: `x86_64-linux`

postgresql13Packages.pointcloud
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
* Running /nix/store/0rcyr8xwzxhcb2dys9ycir1s50qp8k65-automake-1.18.1/bin/aclocal (1.18.1)
* Running /nix/store/0vbv3qlfrn930grhv1wc9a9xmwflmjca-autoconf-2.72/bin/autoconf (2.72)
configure.ac:371: warning: AC_OUTPUT should be used without arguments.
configure.ac:371: You should run autoupdate.
======================================
Now you are ready to run &#x27;./configure&#x27;
======================================
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/sh&quot;
configure flags: --prefix=/nix/store/cwfxbjiq7vj47l0wz46w2pzzgax82lsy-pointcloud-1.2.5 --bindir=/nix/store/cwfxbjiq7vj47l0wz46w2pzzgax82lsy-pointcloud-1.2.5/bin --sbindir=/nix/store/cwfxbjiq7vj47l0wz46w2pzzgax82lsy-pointcloud-1.2.5/sbin --includedir=/nix/store/cwfxbjiq7vj47l0wz46w2pzzgax82lsy-pointcloud-1.2.5/include --mandir=/nix/store/c3h5py8lfwakg71l12pcjyjlw6rbzyng-pointcloud-1.2.5-man/share/man --infodir=/nix/store/cwfxbjiq7vj47l0wz46w2pzzgax82lsy-pointcloud-1.2.5/share/info --docdir=/nix/store/cwfxbjiq7vj47l0wz46w2pzzgax82lsy-pointcloud-1.2.5/share/doc/pointcloud --libdir=/nix/store/cwfxbjiq7vj47l0wz46w2pzzgax82lsy-pointcloud-1.2.5/lib --libexecdir=/nix/store/cwfxbjiq7vj47l0wz46w2pzzgax82lsy-pointcloud-1.2.5/libexec --localedir=/nix/store/cwfxbjiq7vj47l0wz46w2pzzgax82lsy-pointcloud-1.2.5/share/locale --with-xml2config=/nix/store/1fjc9wjx9y47fzkjdjpjwcqcx45q2dyl-libxml2-2.15.0-dev/bin/xml2-config
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... </pre>

postgresql14Packages.pointcloud
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
* Running /nix/store/0rcyr8xwzxhcb2dys9ycir1s50qp8k65-automake-1.18.1/bin/aclocal (1.18.1)
* Running /nix/store/0vbv3qlfrn930grhv1wc9a9xmwflmjca-autoconf-2.72/bin/autoconf (2.72)
configure.ac:371: warning: AC_OUTPUT should be used without arguments.
configure.ac:371: You should run autoupdate.
======================================
Now you are ready to run &#x27;./configure&#x27;
======================================
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/sh&quot;
configure flags: --prefix=/nix/store/pci1m0rk9f538qnwnwffbn49mnx3flgq-pointcloud-1.2.5 --bindir=/nix/store/pci1m0rk9f538qnwnwffbn49mnx3flgq-pointcloud-1.2.5/bin --sbindir=/nix/store/pci1m0rk9f538qnwnwffbn49mnx3flgq-pointcloud-1.2.5/sbin --includedir=/nix/store/pci1m0rk9f538qnwnwffbn49mnx3flgq-pointcloud-1.2.5/include --mandir=/nix/store/qbqpyz6gm7h1hm99jdx70ij3ldvqgh07-pointcloud-1.2.5-man/share/man --infodir=/nix/store/pci1m0rk9f538qnwnwffbn49mnx3flgq-pointcloud-1.2.5/share/info --docdir=/nix/store/pci1m0rk9f538qnwnwffbn49mnx3flgq-pointcloud-1.2.5/share/doc/pointcloud --libdir=/nix/store/pci1m0rk9f538qnwnwffbn49mnx3flgq-pointcloud-1.2.5/lib --libexecdir=/nix/store/pci1m0rk9f538qnwnwffbn49mnx3flgq-pointcloud-1.2.5/libexec --localedir=/nix/store/pci1m0rk9f538qnwnwffbn49mnx3flgq-pointcloud-1.2.5/share/locale --with-xml2config=/nix/store/1fjc9wjx9y47fzkjdjpjwcqcx45q2dyl-libxml2-2.15.0-dev/bin/xml2-config
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... </pre>
