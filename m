From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.m2crypto: 0.46.2 -> 0.47.0
Date: Mon, 16 Feb 2026 21:56:59 +0000
Message-ID: <491175.c3910666792@nixpkgs.nixlore.dev>
In-Reply-To: <491175@nixpkgs.nixlore.dev>
References: <491175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491175#issuecomment-3910666792
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491175`
Commit: `0e1d6af5dc749b1d63e9781234032ae6e9f5dec6`

---
### `aarch64-darwin`

  :x: 18 packages failed to build:

- dnsviz
- dnsviz.dist
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.debianbts
- python313Packages.debianbts.dist
- python313Packages.m2crypto
- python313Packages.m2crypto.dist
- python313Packages.pysimplesoap
- python313Packages.pysimplesoap.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.debianbts
- python314Packages.debianbts.dist
- python314Packages.m2crypto
- python314Packages.m2crypto.dist
- python314Packages.pysimplesoap
- python314Packages.pysimplesoap.dist

---

Error logs: `aarch64-darwin`

python313Packages.m2crypto
<pre>INFO:build_extension:building &#x27;M2Crypto._m2crypto&#x27; extension
INFO:swig_sources:swigging src/SWIG/_m2crypto.i to src/SWIG/_m2crypto_wrap.c
INFO:spawn:swig -python -Isystem_shadowing -I/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/include -I/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/include/python3.13 -I/nix/store/kkd3sgaryc9670ynaswljpmay91p8xkr-openssl-3.6.0-dev/include -I/nix/store/kkd3sgaryc9670ynaswljpmay91p8xkr-openssl-3.6.0-dev/include/openssl -cpperraswarn -includeall -builtin -outdir build/lib.macosx-14.0-arm64-cpython-313/M2Crypto -o src/SWIG/_m2crypto_wrap.c src/SWIG/_m2crypto.i
/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/include/sys/cdefs.h:81: Warning 204: CPP #warning, &quot;&quot;Unsupported compiler detected&quot;&quot;.
/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/include/sys/cdefs.h:1022: Warning 205: CPP #error &quot;Unsupported architecture&quot;.
/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/include/machine/_types.h:36: Warning 205: CPP #error &quot;architecture not supported&quot;.
/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/usr/include/machine/types.h:39: Warning 205: CPP #error &quot;architecture not supported&quot;.
INFO:mkpath:creating build/temp.macosx-14.0-arm64-cpython-313/src/SWIG
INFO:spawn:clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -I/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/include/python3.13 -I/nix/store/kkd3sgaryc9670ynaswljpmay91p8xkr-openssl-3.6.0-dev/include -I/nix/var/nix/b/0xmynlbzy57l7ilc2mgcjqlhkx/source/src/SWIG -c src/SWIG/_m2crypto_wrap.c -o build/temp.macosx-14.0-arm64-cpython-313/src/SWIG/_m2crypto_wrap.o -DTHREADING -Wno-deprecated-declarations
src/SWIG/_m2crypto_wrap.c:4131:1: error: unknown type name &#x27;PRAGMA_IGNORE_UNUSED_LABEL&#x27;
 4131 | PRAGMA_IGNORE_UNUSED_LABEL
      | ^
src/SWIG/_m2crypto_wrap.c:4132:30: error: expected &#x27;;&#x27; after top level declarator
 4132 | PRAGMA_WARN_STRICT_PROTOTYPES
      |                              ^
      |                              ;
2 errors generated.
error: command &#x27;/nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.m2crypto
<pre>       |     ^~~~~~~~~~~~
src/SWIG/_m2crypto_wrap.c:37944:5: warning: excess elements in scalar initializer [-Wexcess-initializers]
 37944 |     (uint32_t) 0,                           /* getitem_version */
       |     ^~~~~~~~~~~~
src/SWIG/_m2crypto_wrap.c:38300:5: warning: excess elements in scalar initializer [-Wexcess-initializers]
 38300 |     (uint32_t) 0,                           /* getitem_version */
       |     ^~~~~~~~~~~~
src/SWIG/_m2crypto_wrap.c:38650:5: warning: excess elements in scalar initializer [-Wexcess-initializers]
 38650 |     (uint32_t) 0,                           /* getitem_version */
       |     ^~~~~~~~~~~~
src/SWIG/_m2crypto_wrap.c:39002:5: warning: excess elements in scalar initializer [-Wexcess-initializers]
 39002 |     (uint32_t) 0,                           /* getitem_version */
       |     ^~~~~~~~~~~~
src/SWIG/_m2crypto_wrap.c:39356:5: warning: excess elements in scalar initializer [-Wexcess-initializers]
 39356 |     (uint32_t) 0,                           /* getitem_version */
       |     ^~~~~~~~~~~~
13 warnings and 2 errors generated.
error: command &#x27;/nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
