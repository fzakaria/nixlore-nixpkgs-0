From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-keeper: 0.30.1 -> 0.33.0
Date: Tue, 14 Apr 2026 17:36:52 +0000
Message-ID: <509219.c4245932833@nixpkgs.nixlore.dev>
In-Reply-To: <509219@nixpkgs.nixlore.dev>
References: <509219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509219#issuecomment-4245932833
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509219`
Commit: `2c0293292601ad36d836bfc91314e56d963a675e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- task-keeper

---

Error logs: `x86_64-linux`

task-keeper
<pre>  HOST_RANLIBFLAGS = None
  cargo:rerun-if-env-changed=RANLIBFLAGS_x86_64_unknown_linux_gnu
  RANLIBFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=RANLIBFLAGS_x86_64-unknown-linux-gnu
  RANLIBFLAGS_x86_64-unknown-linux-gnu = None
  running cd &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f394d731aac4b790/out/openssl-build/build/src&quot; &amp;&amp; env -u CROSS_COMPILE AR=&quot;ar&quot; CC=&quot;/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/cc&quot; RANLIB=&quot;ranlib&quot; &quot;perl&quot; &quot;./Configure&quot; &quot;--prefix=/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f394d731aac4b790/out/openssl-build/install&quot; &quot;--openssldir=/usr/local/ssl&quot; &quot;no-shared&quot; &quot;no-module&quot; &quot;no-tests&quot; &quot;no-comp&quot; &quot;no-zlib&quot; &quot;no-zlib-dynamic&quot; &quot;--libdir=lib&quot; &quot;no-ssl3&quot; &quot;no-md2&quot; &quot;no-rc5&quot; &quot;no-weak-ssl-ciphers&quot; &quot;no-camellia&quot; &quot;no-idea&quot; &quot;no-seed&quot; &quot;linux-x86_64&quot; &quot;-O2&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;-w&quot; &quot;-fno-omit-frame-pointer&quot;
  cargo:warning=configuring OpenSSL build: Command &#x27;perl&#x27; not found. Is perl installed?
  cargo:warning=openssl-src: failed to build OpenSSL from source

  --- stderr

  Error configuring OpenSSL build:
      Command &#x27;perl&#x27; not found. Is perl installed?
      Command failed: cd &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f394d731aac4b790/out/openssl-build/build/src&quot; &amp;&amp; env -u CROSS_COMPILE AR=&quot;ar&quot; CC=&quot;/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/cc&quot; RANLIB=&quot;ranlib&quot; &quot;perl&quot; &quot;./Configure&quot; &quot;--prefix=/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-f394d731aac4b790/out/openssl-build/install&quot; &quot;--openssldir=/usr/local/ssl&quot; &quot;no-shared&quot; &quot;no-module&quot; &quot;no-tests&quot; &quot;no-comp&quot; &quot;no-zlib&quot; &quot;no-zlib-dynamic&quot; &quot;--libdir=lib&quot; &quot;no-ssl3&quot; &quot;no-md2&quot; &quot;no-rc5&quot; &quot;no-weak-ssl-ciphers&quot; &quot;no-camellia&quot; &quot;no-idea&quot; &quot;no-seed&quot; &quot;linux-x86_64&quot; &quot;-O2&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;-w&quot; &quot;-fno-omit-frame-pointer&quot;

warning: build failed, waiting for other jobs to finish...</pre>
