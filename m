From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnix: 1.3.0 -> 1.3.2
Date: Tue, 30 Dec 2025 23:36:11 +0000
Message-ID: <472294.c3700855018@nixpkgs.nixlore.dev>
In-Reply-To: <472294@nixpkgs.nixlore.dev>
References: <472294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472294#issuecomment-3700855018
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472294`
Commit: `6e2ec601387a4b0caa199a829a373a1e413e4106`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- omnix

---

Error logs: `x86_64-linux`

omnix
<pre>
  cargo:warning=   35 | # define _(args) args

  cargo:warning=      |                  ^~~~

  cargo:warning=oniguruma/src/regparse.c:1922:1: note: &#x27;i_free_callout_tag_entry&#x27; declared here

  cargo:warning= 1922 | i_free_callout_tag_entry(UChar* key, CalloutTagVal e, void* arg ARG_UNUSED)

  cargo:warning=      | ^~~~~~~~~~~~~~~~~~~~~~~~

  exit status: 1

  --- stderr

  error occurred: Command &quot;/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/cc&quot; &quot;-Os&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;-I&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-02b90454dcd6bc2f/out&quot; &quot;-I&quot; &quot;oniguruma/src&quot; &quot;-DHAVE_UNISTD_H=1&quot; &quot;-DHAVE_SYS_TYPES_H=1&quot; &quot;-DHAVE_SYS_TIME_H=1&quot; &quot;-o&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-02b90454dcd6bc2f/out/oniguruma/src/regparse.o&quot; &quot;-c&quot; &quot;oniguruma/src/regparse.c&quot; with args &quot;cc&quot; did not execute successfully (status code exit status: 1).

warning: build failed, waiting for other jobs to finish...</pre>
