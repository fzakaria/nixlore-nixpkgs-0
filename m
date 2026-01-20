From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnbd: 1.22.1 -> 1.22.5
Date: Tue, 20 Jan 2026 16:26:03 +0000
Message-ID: <479848.c3773806888@nixpkgs.nixlore.dev>
In-Reply-To: <479848@nixpkgs.nixlore.dev>
References: <479848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479848#issuecomment-3773806888
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479848`
Commit: `72f7ca68f30ea78b1a7ff9017a7432e8a5b5183e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xfstests

  :white_check_mark: 30 packages built:

- ceph (ceph-dev)
- ceph-client (ceph-client.client, ceph-client.dev, ceph-client.doc, ceph-client.lib, ceph-client.man, ceph-dev.client, ceph.client)
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.client, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- fio
- kdiskmark
- libnbd
- nbdkit
- ocamlPackages.nbd
- ocamlPackages_latest.nbd
- poke
- poke.dev
- poke.info
- poke.lib
- poke.man
- python313Packages.libnbd
- python314Packages.libnbd
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- virt-v2v
- virtnbdbackup
- virtnbdbackup.dist

---

Error logs: `x86_64-linux`

xfstests
<pre>  601 | extern void srand48 (long int __seedval) __THROW;
      |             ^~~~~~~
random_range.c:596:5: error: too many arguments to function &#x27;srand48&#x27;; expected 0, have 1
  596 |     srand48(s);
      |     ^~~~~~~ ~
random_range.c:594:17: note: declared here
  594 |     extern void srand48();
      |                 ^~~~~~~
make[2]: *** [../include/buildrules:51: random_range.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
file_lock.c: In function &#x27;file_lock&#x27;:
file_lock.c:37:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
   37 | file_lock(fd, flags, errormsg)
      | ^~~~~~~~~
file_lock.c: In function &#x27;record_lock&#x27;:
file_lock.c:112:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
  112 | record_lock(fd, flags, start, len, errormsg)
      | ^~~~~~~~~~~
make[1]: *** [include/buildrules:30: lib] Error 2
make: *** [Makefile:51: default] Error 2</pre>
