From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: init at 1.0.0
Date: Sat, 06 Dec 2025 23:28:14 +0000
Message-ID: <468548.c3621361999@nixpkgs.nixlore.dev>
In-Reply-To: <468548@nixpkgs.nixlore.dev>
References: <468548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468548#issuecomment-3621361999
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468548`
Commit: [`5d652ccf13d16f04300517f79bcf22bf3a085ea2`](https://github.com/NixOS/nixpkgs/commit/5d652ccf13d16f04300517f79bcf22bf3a085ea2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d652ccf13d16f04300517f79bcf22bf3a085ea2..pull/468548/head))
Merge: [`b48734999f273ecdb21566a388ed42085ae11e78`](https://github.com/NixOS/nixpkgs/commit/b48734999f273ecdb21566a388ed42085ae11e78)

Logs: https://github.com/lonerOrz/nixpkgs-review-gha/actions/runs/19995659841

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- ntfsprogs-plus
- ntfsprogs-plus.dev
- ntfsprogs-plus.doc
- ntfsprogs-plus.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- ntfsprogs-plus
- ntfsprogs-plus.dev
- ntfsprogs-plus.doc
- ntfsprogs-plus.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- ntfsprogs-plus
- ntfsprogs-plus.dev
- ntfsprogs-plus.doc
- ntfsprogs-plus.man

---

Error logs: `x86_64-darwin`

ntfsprogs-plus
<pre>clang: error: linker command failed with exit code 1 (use -v to see invocation)
libtool: link: clang -g -O2 -Wall -o .libs/mkntfs mkntfs-attrdef.o mkntfs-sd.o mkntfs-mkntfs.o mkntfs-utils.o  ../libntfs/.libs/libntfs.dylib -framework CoreFoundation
make[2]: *** [Makefile:619: ntfsinfo] Error 1
make[2]: *** Waiting for unfinished jobs....
Undefined symbols for architecture x86_64:
  &quot;_libintl_setlocale&quot;, referenced from:
      _utils_set_locale in utils.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:615: ntfscluster] Error 1
Undefined symbols for architecture x86_64:
  &quot;_libintl_setlocale&quot;, referenced from:
      _utils_set_locale in mkntfs-utils.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:603: mkntfs] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-33711-813127627/source/src&#x27;
make[1]: *** [Makefile:509: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-33711-813127627/source&#x27;
make: *** [Makefile:420: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- ntfsprogs-plus
- ntfsprogs-plus.dev
- ntfsprogs-plus.doc
- ntfsprogs-plus.man

---

Error logs: `aarch64-darwin`

ntfsprogs-plus
<pre>/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=link clang  -g -O2 -Wall  -framework CoreFoundation -o ntfscluster ntfscluster.o cluster.o utils.o ../libntfs/libntfs.la
libtool: link: clang -g -O2 -Wall -o .libs/ntfsinfo ntfsinfo.o utils.o  ../libntfs/.libs/libntfs.dylib -framework CoreFoundation
libtool: link: clang -g -O2 -Wall -o .libs/ntfscluster ntfscluster.o cluster.o utils.o  ../libntfs/.libs/libntfs.dylib -framework CoreFoundation
Undefined symbols for architecture arm64:
  &quot;_libintl_setlocale&quot;, referenced from:
      _utils_set_locale in utils.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
Undefined symbols for architecture arm64:
  &quot;_libintl_setlocale&quot;, referenced from:
      _utils_set_locale in utils.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:619: ntfsinfo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [Makefile:615: ntfscluster] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-5585-2872397393/source/src&#x27;
make[1]: *** [Makefile:509: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-5585-2872397393/source&#x27;
make: *** [Makefile:420: all] Error 2</pre>
