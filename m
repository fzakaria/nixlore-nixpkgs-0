From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexa: review fixes, drop ffmpeg support
Date: Mon, 06 Apr 2026 23:11:33 +0000
Message-ID: <507360.c4195503612@nixpkgs.nixlore.dev>
In-Reply-To: <507360@nixpkgs.nixlore.dev>
References: <507360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507360#issuecomment-4195503612
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507360`
Commit: [`326d40898b9983d2d014c226118dbc88972641a5`](https://github.com/NixOS/nixpkgs/commit/326d40898b9983d2d014c226118dbc88972641a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/326d40898b9983d2d014c226118dbc88972641a5..pull/507360/head))
Merge: [`cc317b272876cb11cd3174905011de9c7c37e3c8`](https://github.com/NixOS/nixpkgs/commit/cc317b272876cb11cd3174905011de9c7c37e3c8)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24055680380

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nexa

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nexa

---

Error logs: `aarch64-linux`

nexa
<pre>/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `BIO_read@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `EVP_MD_CTX_free@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `SSL_CTX_get_cert_store@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `EVP_DigestVerifyInit@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `SSL_get_verify_result@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `SSL_free@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `SSL_CTX_set_default_passwd_cb_userdata@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `OPENSSL_sk_num@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `SSL_set_verify@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `SSL_CTX_set_cert_store@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `EVP_PKEY_new_raw_public_key@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `X509_get_ext_d2i@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `X509_NAME_get_text_by_NID@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `SSL_CTX_load_verify_locations@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `EVP_md5@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `ERR_get_error@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `SSL_connect@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `EVP_DigestInit_ex@OPENSSL_3.0.0&#x27;
/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld: /build/source/runner/build/libnexa_bridge.so: undefined reference to `SSL_CTX_get_options@OPENSSL_3.0.0&#x27;
collect2: error: ld returned 1 exit status</pre>
