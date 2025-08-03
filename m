From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sipsimple: init at 5.3.3.2
Date: Sun, 03 Aug 2025 16:55:54 +0000
Message-ID: <428896.c3148550658@nixpkgs.nixlore.dev>
In-Reply-To: <428896@nixpkgs.nixlore.dev>
References: <428896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428896#issuecomment-3148550658
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428896`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16707239381

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428896-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ljd91zz1xf9fh4na1cyc1iyj6l0d18ys-python3.12-python3-sipsimple-5.3.3.2 \
  /nix/store/qk7028aya9y1i2kx6s39lw76ncq7wfii-python3.12-python3-sipsimple-5.3.3.2-dist \
  /nix/store/dld2xvr8d7ly0amzmpgrdq5l1kqyv3lr-python3.13-python3-sipsimple-5.3.3.2 \
  /nix/store/bygiz49pp3198qlqjnvacmxjqqbmqb5a-python3.13-python3-sipsimple-5.3.3.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.sipsimple
- python312Packages.sipsimple.dist
- python313Packages.sipsimple
- python313Packages.sipsimple.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.sipsimple
- python312Packages.sipsimple.dist
- python313Packages.sipsimple
- python313Packages.sipsimple.dist

---

Error logs: `aarch64-linux`

python312Packages.sipsimple
<pre>                 from ../../zsrtp/zrtp/srtp/CryptoContextCtrl.h:29,
                 from ../../zsrtp/zrtp/srtp/CryptoContextCtrl.cpp:27:
../../zsrtp/zrtp/cryptcommon/skeinApi.h:17: warning: ignoring ‘#pragma clang diagnostic’ [-Wunknown-pragmas]
   17 | #pragma clang diagnostic push
../../zsrtp/zrtp/cryptcommon/skeinApi.h:18: warning: ignoring ‘#pragma ide diagnostic’ [-Wunknown-pragmas]
   18 | #pragma ide diagnostic ignored "OCUnusedGlobalDeclarationInspection"
../../zsrtp/zrtp/cryptcommon/skeinApi.h:247: warning: ignoring ‘#pragma clang diagnostic’ [-Wunknown-pragmas]
  247 | #pragma clang diagnostic pop
ar: creating ../../lib/libzsrtp-aarch64-unknown-linux-gnu.a
../../webrtc/src/webrtc//modules/audio_processing/aec/aec_core_sse2.c:15:10: fatal error: emmintrin.h: No such file or directory
   15 | #include <emmintrin.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
make[3]: *** [/build/source/build/temp.linux-aarch64-cpython-312/pjsip/build/rules.mak:163: output/libwebrtc-aarch64-unknown-linux-gnu/modules/audio_processing/aec/aec_core_sse2.o] Error 1
make[2]: *** [Makefile:89: libwebrtc-aarch64-unknown-linux-gnu.a] Error 2
make[1]: *** [Makefile:7: all] Error 1
make: *** [Makefile:14: all] Error 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.sipsimple
<pre>                 from ../../zsrtp/zrtp/srtp/CryptoContextCtrl.h:29,
                 from ../../zsrtp/zrtp/srtp/CryptoContextCtrl.cpp:27:
../../zsrtp/zrtp/cryptcommon/skeinApi.h:17: warning: ignoring ‘#pragma clang diagnostic’ [-Wunknown-pragmas]
   17 | #pragma clang diagnostic push
../../zsrtp/zrtp/cryptcommon/skeinApi.h:18: warning: ignoring ‘#pragma ide diagnostic’ [-Wunknown-pragmas]
   18 | #pragma ide diagnostic ignored "OCUnusedGlobalDeclarationInspection"
../../zsrtp/zrtp/cryptcommon/skeinApi.h:247: warning: ignoring ‘#pragma clang diagnostic’ [-Wunknown-pragmas]
  247 | #pragma clang diagnostic pop
ar: creating ../../lib/libzsrtp-aarch64-unknown-linux-gnu.a
../../webrtc/src/webrtc//modules/audio_processing/aec/aec_core_sse2.c:15:10: fatal error: emmintrin.h: No such file or directory
   15 | #include <emmintrin.h>
      |          ^~~~~~~~~~~~~
compilation terminated.
make[3]: *** [/build/source/build/temp.linux-aarch64-cpython-313/pjsip/build/rules.mak:163: output/libwebrtc-aarch64-unknown-linux-gnu/modules/audio_processing/aec/aec_core_sse2.o] Error 1
make[2]: *** [Makefile:89: libwebrtc-aarch64-unknown-linux-gnu.a] Error 2
make[1]: *** [Makefile:7: all] Error 1
make: *** [Makefile:14: all] Error 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
