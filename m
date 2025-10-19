From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: 0.0.10 -> 0.1.2
Date: Sun, 19 Oct 2025 14:48:46 +0000
Message-ID: <453548.c3419723965@nixpkgs.nixlore.dev>
In-Reply-To: <453548@nixpkgs.nixlore.dev>
References: <453548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453548#issuecomment-3419723965
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453548`
Commit: [`cd84324f79e4f39e5b60cad200e1d1ea6f853a65`](https://github.com/NixOS/nixpkgs/commit/cd84324f79e4f39e5b60cad200e1d1ea6f853a65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd84324f79e4f39e5b60cad200e1d1ea6f853a65..pull/453548/head))
Merge: [`d6be231df14aaa3732e9adf4d30e3cb2118f0191`](https://github.com/NixOS/nixpkgs/commit/d6be231df14aaa3732e9adf4d30e3cb2118f0191)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18631919296

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- comodoro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- comodoro

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- comodoro

---

Error logs: `x86_64-darwin`

comodoro
<pre>
  cargo:warning=      |  ~~~~~~~^

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2WD5QDAT5Q5GQ/CoreServices-3TG98OEH4AQQP.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2WD5QDAT5Q5GQ/Foundation-3PRTYFIXGB0J6.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2WD5QDAT5Q5GQ/ObjectiveC-31BR488XSA0EB.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=5 errors generated.

  exit status: 1

  --- stderr

  error occurred: Command env -u IPHONEOS_DEPLOYMENT_TARGET &quot;/nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;-arch&quot; &quot;x86_64&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=11.3&quot; &quot;-o&quot; &quot;/nix/build/nix-17823-1879920837/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-a0a4783aeca74377/out/objc/notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot; with args &quot;cc&quot; did not execute successfully (status code exit status: 1).

warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- comodoro

---

Error logs: `aarch64-darwin`

comodoro
<pre>
  cargo:warning=      |  ~~~~~~~^

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/DLRF112UHFZI/CoreServices-1AT71LDEM22P3.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/DLRF112UHFZI/Foundation-2XXH82F79KP4C.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/DLRF112UHFZI/ObjectiveC-38UNNGHFIHXX6.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=5 errors generated.

  exit status: 1

  --- stderr

  error occurred: Command env -u IPHONEOS_DEPLOYMENT_TARGET &quot;/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-arch&quot; &quot;arm64&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=11.3&quot; &quot;-o&quot; &quot;/nix/build/nix-34969-3584210806/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-6d54f4d65c66a874/out/objc/notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot; with args &quot;cc&quot; did not execute successfully (status code exit status: 1).

warning: build failed, waiting for other jobs to finish...</pre>
