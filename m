From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] mbedtls: fix cross build
Date: Sun, 02 Aug 2026 21:28:36 +0000
Message-ID: <548252.c5160423558@nixpkgs.nixlore.dev>
In-Reply-To: <548252@nixpkgs.nixlore.dev>
References: <548252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548252#issuecomment-5160423558
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548252 --checkout base --pkgs=pkgsCross.raspberryPi --package mbedtls_4`
Commit: `52c120aeca3277e79aa6cf76599a3715a460f002`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsCross.raspberryPi.mbedtls_4

---

pkgsCross.raspberryPi.mbedtls_4
<pre>                      c2pread, c2pwrite,
                      ^^^^^^^^^^^^^^^^^^
                      errread, errwrite)
                      ^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/05xfwnl62nipbw1ankbcv2crjhb9a918-python3-3.13.14/lib/python3.13/subprocess.py&quot;, line 1820, in _posix_spawn
    self.pid = os.posix_spawn(executable, args, env, **kwargs)
               ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 8] Exec format error: &#x27;/build/tmp--im4hns4r&#x27;
[238/846] Building C object CMakeFiles/mbedtls_test_helpers.dir/tests/src/certs.c.o
[239/846] Building C object tf-psa-crypto/CMakeFiles/tf_psa_crypto_test.dir/framework/tests/src/drivers/hash.c.o
[240/846] Building C object library/CMakeFiles/mbedtls.dir/ssl_tls13_client.c.o
[241/846] Building C object tf-psa-crypto/CMakeFiles/tf_psa_crypto_test.dir/framework/tests/src/bignum_helpers.c.o
[242/846] Building C object tf-psa-crypto/CMakeFiles/tf_psa_crypto_test.dir/framework/tests/src/asn1_helpers.c.o
[243/846] Building C object library/CMakeFiles/mbedtls.dir/ssl_tls13_server.c.o
[244/846] Building C object library/CMakeFiles/mbedtls.dir/ssl_msg.c.o
[245/846] Building C object CMakeFiles/mbedtls_test_helpers.dir/tests/src/test_helpers/ssl_helpers.c.o
[246/846] Building C object CMakeFiles/mbedtls_test.dir/framework/tests/src/psa_exercise_key.c.o
[247/846] Building C object library/CMakeFiles/mbedtls.dir/ssl_tls.c.o
[248/846] Building C object tf-psa-crypto/core/CMakeFiles/tfpsacrypto_static.dir/psa_crypto.c.o
ninja: build stopped: subcommand failed.</pre>
