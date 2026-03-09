From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 09 Mar 2026 22:44:14 +0000
Message-ID: <494583.c4027400059@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4027400059
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494583`
Commit: [`244386e0f2ebca05f28c919249eba14f2bd96af2`](https://github.com/NixOS/nixpkgs/commit/244386e0f2ebca05f28c919249eba14f2bd96af2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/244386e0f2ebca05f28c919249eba14f2bd96af2..pull/494583/head))
Merge: [`e6b98a4a0a4d6a17c0536e374c53a23289697425`](https://github.com/NixOS/nixpkgs/commit/e6b98a4a0a4d6a17c0536e374c53a23289697425)

Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/22871377142

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- ceph (ceph-dev)
- ceph-client (ceph-client.client, ceph-client.dev, ceph-client.doc, ceph-client.lib, ceph-client.man, ceph-dev.client, ceph.client)
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.client, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- ceph (ceph-dev)
- ceph-client (ceph-client.client, ceph-client.dev, ceph-client.doc, ceph-client.lib, ceph-client.man, ceph-dev.client, ceph.client)
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.client, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga

---

Error logs: `aarch64-linux`

ceph
<pre>fatal: unable to access &#x27;https://github.com/ceph/uadk.git/&#x27;: Could not resolve host: github.com
Cloning into &#x27;uadk&#x27;...
fatal: unable to access &#x27;https://github.com/ceph/uadk.git/&#x27;: Could not resolve host: github.com
Cloning into &#x27;uadk&#x27;...
fatal: unable to access &#x27;https://github.com/ceph/uadk.git/&#x27;: Could not resolve host: github.com
Had to git clone more than once: 3 times.
CMake Error at /build/ceph-src-20.2.0/build/uadk_ext-prefix/tmp/uadk_ext-gitclone.cmake:50 (message):
  Failed to clone repository: &#x27;https://github.com/ceph/uadk.git&#x27;

make[2]: *** [CMakeFiles/uadk_ext.dir/build.make:98: uadk_ext-prefix/src/uadk_ext-stamp/uadk_ext-download] Error 1
make[1]: *** [CMakeFiles/Makefile2:2585: CMakeFiles/uadk_ext.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  1%] Linking C static library ../../lib/libcommon_utf8.a
[  1%] Building CXX object src/fmt/CMakeFiles/fmt.dir/src/os.cc.o
[  1%] Built target oprequest-tp
[  1%] Built target common_utf8
[  1%] Linking CXX static library ../../lib/libfmt.a
[  1%] Built target fmt
make: *** [Makefile:146: all] Error 2</pre>
