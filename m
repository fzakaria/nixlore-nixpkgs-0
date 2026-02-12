From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: fix broken download link after recompiling, upgrade to 0.9.14
Date: Thu, 12 Feb 2026 20:51:07 +0000
Message-ID: <450515.c3893322761@nixpkgs.nixlore.dev>
In-Reply-To: <450515@nixpkgs.nixlore.dev>
References: <450515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450515#issuecomment-3893322761
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450515`
Commit: `ed414247d788c464094e3b54b8b92b88ab737093`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sagittarius-scheme

---

Error logs: `aarch64-linux`

sagittarius-scheme
<pre>[ 49%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/encauth/siv/siv.c.o
[ 49%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_find_prng.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_prng_descriptor.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_prng_is_valid.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_register_prng.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_unregister_prng.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/chacha20.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/fortuna.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/rng_get_bytes.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/rc4.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/rng_make_prng.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/sober128.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/sprng.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/yarrow.c.o
[ 53%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/hkdf/hkdf.c.o
[ 53%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/pkcs12/pkcs12_kdf.c.o
[ 53%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/bcrypt/bcrypt.c.o
[ 53%] Linking C static library liblibtomcrypt.a
[ 53%] Built target libtomcrypt
make: *** [Makefile:136: all] Error 2</pre>
