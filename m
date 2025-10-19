From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-usbip: fix build failure with cmake 4
Date: Sun, 19 Oct 2025 00:27:04 +0000
Message-ID: <453371.c3419092230@nixpkgs.nixlore.dev>
In-Reply-To: <453371@nixpkgs.nixlore.dev>
References: <453371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453371#issuecomment-3419092230
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453371`
Commit: [`bca1ebb34d025141eaeecc456a25c1d4c4b81148`](https://github.com/NixOS/nixpkgs/commit/bca1ebb34d025141eaeecc456a25c1d4c4b81148) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bca1ebb34d025141eaeecc456a25c1d4c4b81148..pull/453371/head))
Merge: [`8cbd4d76895894e0d6c759943da8d2a04cc5a01d`](https://github.com/NixOS/nixpkgs/commit/8cbd4d76895894e0d6c759943da8d2a04cc5a01d)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/18622842891

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- canokey-usbip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- canokey-usbip

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- canokey-usbip

---

Error logs: `x86_64-darwin`

canokey-usbip
<pre>  383 |  * \retval #PSA_ERROR_DATA_CORRUPT
      |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
  384 |  * \retval #PSA_ERROR_DATA_INVALID
      |  ~
/nix/build/nix-7716-3269087624/source/canokey-core/canokey-crypto/patched/mbedtls/include/psa/crypto.h:384:34: error: empty paragraph passed to &#x27;\retval&#x27; command [-Werror,-Wdocumentation]
  384 |  * \retval #PSA_ERROR_DATA_INVALID
      |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
  385 |  * \retval #PSA_ERROR_BAD_STATE
      |  ~
/nix/build/nix-7716-3269087624/source/canokey-core/canokey-crypto/patched/mbedtls/include/psa/crypto.h:495:23: error: empty paragraph passed to &#x27;\retval&#x27; command [-Werror,-Wdocumentation]
  495 |  * \retval #PSA_SUCCESS
      |    ~~~~~~~~~~~~~~~~~~~^
  496 |  * \retval #PSA_ERROR_INVALID_HANDLE
      |  ~
fatal error: too many errors emitted, stopping now [-ferror-limit=]
make[2]: *** [canokey-core/canokey-crypto/patched/mbedtls/library/CMakeFiles/mbedcrypto.dir/build.make:807: canokey-core/canokey-crypto/patched/mbedtls/library/CMakeFiles/mbedcrypto.dir/psa_crypto_aead.c.o] Error 1
20 errors generated.
make[2]: *** [canokey-core/canokey-crypto/patched/mbedtls/library/CMakeFiles/mbedcrypto.dir/build.make:821: canokey-core/canokey-crypto/patched/mbedtls/library/CMakeFiles/mbedcrypto.dir/psa_crypto_cipher.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:387: canokey-core/canokey-crypto/patched/mbedtls/library/CMakeFiles/mbedcrypto.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- canokey-usbip

---

Error logs: `aarch64-darwin`

canokey-usbip
<pre>/nix/build/nix-4583-3514509236/source/canokey-core/canokey-crypto/patched/mbedtls/include/psa/crypto.h:383:34: error: empty paragraph passed to &#x27;\retval&#x27; command [-Werror,-Wdocumentation]
  383 |  * \retval #PSA_ERROR_DATA_CORRUPT
      |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
  384 |  * \retval #PSA_ERROR_DATA_INVALID
      |  ~
/nix/build/nix-4583-3514509236/source/canokey-core/canokey-crypto/patched/mbedtls/include/psa/crypto.h:384:34: error: empty paragraph passed to &#x27;\retval&#x27; command [-Werror,-Wdocumentation]
  384 |  * \retval #PSA_ERROR_DATA_INVALID
      |    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
  385 |  * \retval #PSA_ERROR_BAD_STATE
      |  ~
/nix/build/nix-4583-3514509236/source/canokey-core/canokey-crypto/patched/mbedtls/include/psa/crypto.h:495:23: error: empty paragraph passed to &#x27;\retval&#x27; command [-Werror,-Wdocumentation]
  495 |  * \retval #PSA_SUCCESS
      |    ~~~~~~~~~~~~~~~~~~~^
  496 |  * \retval #PSA_ERROR_INVALID_HANDLE
      |  ~
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [canokey-core/canokey-crypto/patched/mbedtls/library/CMakeFiles/mbedcrypto.dir/build.make:821: canokey-core/canokey-crypto/patched/mbedtls/library/CMakeFiles/mbedcrypto.dir/psa_crypto_cipher.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:387: canokey-core/canokey-crypto/patched/mbedtls/library/CMakeFiles/mbedcrypto.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
