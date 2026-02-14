From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: fix broken download link after recompiling, upgrade to 0.9.14
Date: Sat, 14 Feb 2026 20:13:27 +0000
Message-ID: <450515.c3902446429@nixpkgs.nixlore.dev>
In-Reply-To: <450515@nixpkgs.nixlore.dev>
References: <450515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450515#issuecomment-3902446429
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450515`
Commit: [`4952aa46ea9fce394b093165e39a39b13e323467`](https://github.com/NixOS/nixpkgs/commit/4952aa46ea9fce394b093165e39a39b13e323467) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4952aa46ea9fce394b093165e39a39b13e323467..pull/450515/head))
Merge: [`0544ad2019c026b6506c909a49a07aa3523b924b`](https://github.com/NixOS/nixpkgs/commit/0544ad2019c026b6506c909a49a07aa3523b924b)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/22023467714

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sagittarius-scheme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sagittarius-scheme

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sagittarius-scheme

---

Error logs: `x86_64-darwin`

sagittarius-scheme
<pre>[ 49%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_prng_descriptor.c.o
[ 49%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_prng_is_valid.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_register_prng.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_unregister_prng.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/chacha20.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/fortuna.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/rc4.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/rng_get_bytes.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/rng_make_prng.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/sober128.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/sprng.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/yarrow.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/hkdf/hkdf.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/pkcs12/pkcs12_kdf.c.o
[ 53%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/bcrypt/bcrypt.c.o
[ 53%] Linking C static library liblibtomcrypt.a
/nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/ranlib: file: liblibtomcrypt.a(crypt_argchk.c.o) has no symbols
/nix/store/2g5sj60rd069ibv300i35yn5l4x967rm-clang-wrapper-21.1.8/bin/ranlib: file: liblibtomcrypt.a(aesni.c.o) has no symbols
[ 53%] Built target libtomcrypt
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sagittarius-scheme

---

Error logs: `aarch64-darwin`

sagittarius-scheme
<pre>[ 49%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/encauth/siv/siv.c.o
[ 49%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_find_prng.c.o
[ 49%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_prng_descriptor.c.o
[ 49%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_prng_is_valid.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_unregister_prng.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/crypt/crypt_register_prng.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/chacha20.c.o
[ 50%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/fortuna.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/rc4.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/rng_get_bytes.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/rng_make_prng.c.o
[ 51%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/sober128.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/sprng.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/prngs/yarrow.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/hkdf/hkdf.c.o
[ 52%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/pkcs12/pkcs12_kdf.c.o
[ 53%] Building C object ext/crypto/libtomcrypt/CMakeFiles/libtomcrypt.dir/src/misc/bcrypt/bcrypt.c.o
[ 53%] Linking C static library liblibtomcrypt.a
[ 53%] Built target libtomcrypt
make: *** [Makefile:136: all] Error 2</pre>
