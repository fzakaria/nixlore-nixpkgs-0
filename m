From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libpostal: 1.1 -> 1.1.4
Date: Wed, 25 Nov 2026 02:05:45 +0000
Message-ID: <467868.c7150310872@nixpkgs.nixlore.dev>
In-Reply-To: <467868@nixpkgs.nixlore.dev>
References: <467868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467868#issuecomment-7150310872
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467868`
Commit: `4ead5e29d667a37c4fc05b6b42b27363a59986f0`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- osmscout-server

  :white_check_mark: 4 packages built:

- amass
- easyeasm
- libpostal
- libpostalWithData

---

Error logs: `x86_64-linux`

osmscout-server
<pre>/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: warning: libsodium.so.26, needed by /nix/store/w709lpwmd5s3c71wv4z6xzb96d4akq0r-valhalla-3.9.1/lib/libvalhalla.so, not found (try using -rpath or -rpath-link)
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `crypto_box_open&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `crypto_secretbox&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `crypto_box_beforenm&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `sodium_free&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `sodium_init&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `crypto_box_open_afternm&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `crypto_box_easy_afternm&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `crypto_box_keypair&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `randombytes&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `crypto_scalarmult_base&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `crypto_secretbox_open&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `crypto_box&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `crypto_box_afternm&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `sodium_allocarray&#x27;
/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46/bin/ld.bfd: /nix/store/qy9yq749x7kbbwm78lijzif3z90n9xfs-zeromq-4.3.5/lib/libzmq.so: undefined reference to `crypto_box_open_easy_afternm&#x27;
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:409: osmscout-server] Error 1
make[1]: Leaving directory &#x27;/build/source/server&#x27;
make: *** [Makefile:48: sub-server-make_first] Error 2</pre>
