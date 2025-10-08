From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navicat-premium: 17.3.1 -> 17.3.3
Date: Wed, 08 Oct 2025 11:04:24 +0000
Message-ID: <449773.c3380995764@nixpkgs.nixlore.dev>
In-Reply-To: <449773@nixpkgs.nixlore.dev>
References: <449773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449773#issuecomment-3380995764
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449773`
Commit: [`c54d5bfc690c421809cb708cdd3057d99f2edcc8`](https://github.com/NixOS/nixpkgs/commit/c54d5bfc690c421809cb708cdd3057d99f2edcc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c54d5bfc690c421809cb708cdd3057d99f2edcc8..pull/449773/head))
Merge: [`0b6c3f86be8b91a6768cd17a7a04b070acf2883a`](https://github.com/NixOS/nixpkgs/commit/0b6c3f86be8b91a6768cd17a7a04b070acf2883a)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18341471347

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- navicat-premium

---
### `aarch64-linux`

  :x: 1 package failed to build:

- navicat-premium

---

Error logs: `aarch64-linux`

navicat-premium
<pre>    libcurl.so.4 -&gt; found: /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib
    libcjson.so.1 -&gt; found: /nix/store/6ph6jbd07fbrd1jh5v18p3izc4hcabqz-cjson-1.7.19/lib
    libssl.so.1.1 -&gt; found: /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib
    libcrypto.so.1.1 -&gt; found: /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib
    libgssapi_krb5_gauss.so.2 -&gt; found: /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib/pq-g
    libgssrpc_gauss.so.4 -&gt; found: /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib/pq-g
    libkrb5_gauss.so.3 -&gt; found: /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib/pq-g
    libkrb5support_gauss.so.0 -&gt; found: /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib/pq-g
    libk5crypto_gauss.so.3 -&gt; found: /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib/pq-g
    libcom_err_gauss.so.3 -&gt; found: /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib/pq-g
    libstdc++.so.6 -&gt; found: /nix/store/4hdk218lw18xm1pic8ag0gssr8pjlmpv-gcc-14.3.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/24vw3bwhz4gbxa2xlq9jvmrnxs2034v3-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib:/nix/store/6ph6jbd07fbrd1jh5v18p3izc4hcabqz-cjson-1.7.19/lib:/nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib/pq-g:/nix/store/4hdk218lw18xm1pic8ag0gssr8pjlmpv-gcc-14.3.0-lib/lib:/nix/store/24vw3bwhz4gbxa2xlq9jvmrnxs2034v3-gcc-14.3.0-libgcc/lib
auto-patchelf: 4 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgs_ktool.so wanted by /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib/pq-g/libgauss_cl_jni.so
error: auto-patchelf could not satisfy dependency libkmc.so wanted by /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib/pq-g/libgauss_cl_jni.so
error: auto-patchelf could not satisfy dependency libgs_ktool.so wanted by /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib/pq-g/libpq_ce.so.5.5
error: auto-patchelf could not satisfy dependency libkmc.so wanted by /nix/store/dqgyd0y9pn3snknxkjd83v2xyvz457q2-navicat-premium-17.3.3/lib/pq-g/libpq_ce.so.5.5
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>
