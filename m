From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modrinth-app-unwrapped: 0.10.5 -> 0.10.23
Date: Mon, 01 Dec 2025 18:04:34 +0000
Message-ID: <466573.c3598092378@nixpkgs.nixlore.dev>
In-Reply-To: <466573@nixpkgs.nixlore.dev>
References: <466573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466573#issuecomment-3598092378
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466573`
Commit: `07ee2e24fec9edb3a48a65c097e78da19290224e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped

---

Error logs: `x86_64-linux`

modrinth-app-unwrapped
<pre>@modrinth/app-frontend:build: error during build:
@modrinth/app-frontend:build: [vite:define] The service was stopped: write EPIPE
@modrinth/app-frontend:build: file: /build/source/node_modules/.pnpm/pinia@2.1.7_typescript@5.5.4_vue@3.5.13_typescript@5.5.4_/node_modules/pinia/dist/pinia.mjs
@modrinth/app-frontend:build:     at /build/source/node_modules/.pnpm/esbuild@0.21.5/node_modules/esbuild/lib/main.js:737:38
@modrinth/app-frontend:build:     at responseCallbacks.&lt;computed&gt; (/build/source/node_modules/.pnpm/esbuild@0.21.5/node_modules/esbuild/lib/main.js:622:9)
@modrinth/app-frontend:build:     at afterClose (/build/source/node_modules/.pnpm/esbuild@0.21.5/node_modules/esbuild/lib/main.js:613:28)
@modrinth/app-frontend:build:     at /build/source/node_modules/.pnpm/esbuild@0.21.5/node_modules/esbuild/lib/main.js:1983:18
@modrinth/app-frontend:build:     at onwriteError (node:internal/streams/writable:605:3)
@modrinth/app-frontend:build:     at process.processTicksAndRejections (node:internal/process/task_queues:92:21)
@modrinth/app-frontend:build:  ELIFECYCLE  Command failed with exit code 1.
@modrinth/app-frontend:build: ERROR: command finished with error: command (/build/source/apps/app-frontend) /nix/store/mr3qhmaxkifa5ia0wwq3azpb0z6i4nzk-pnpm-9.15.9/bin/pnpm run build exited (1)
@modrinth/app-frontend#build: command (/build/source/apps/app-frontend) /nix/store/mr3qhmaxkifa5ia0wwq3azpb0z6i4nzk-pnpm-9.15.9/bin/pnpm run build exited (1)

 Tasks:    0 successful, 1 total
Cached:    0 cached, 1 total
  Time:    21.227s
Failed:    @modrinth/app-frontend#build

 ERROR  run failed: command  exited (1)
       Error beforeBuildCommand `pnpm turbo run build --filter=@modrinth/app-frontend` failed with exit code 1</pre>

---

Error logs: `x86_64-darwin`

modrinth-app-unwrapped
<pre>   Compiling nu-ansi-term v0.50.3
   Compiling notify v8.2.0
   Compiling tracing-subscriber v0.3.20
   Compiling pin-project v1.1.10
error: failed to run custom build command for `cidre v0.11.3`

Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-81362-483183952/source/target/release/build/cidre-82a30b9e8c27826a/build-script-build` (exit status: 101)
  --- stdout
  cargo:rustc-link-lib=clang_rt.osx
  cargo:rustc-link-search=/nix/store/fvj17s7clsf2n4rhyq0qqcrqhzybdqrz-clang-wrapper-21.1.2/resource-root/lib/darwin
  cargo:rerun-if-changed=./pomace/

  --- stderr

  thread &#x27;main&#x27; (9308797) panicked at /nix/var/nix/builds/nix-81362-483183952/modrinth-app-unwrapped-0.10.21-vendor/cidre-0.11.3/build.rs:131:14:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: &quot;No such file or directory&quot; }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

---

Error logs: `aarch64-darwin`

modrinth-app-unwrapped
<pre>   Compiling half v1.8.3
   Compiling tungstenite v0.27.0
   Compiling pin-project v1.1.10
   Compiling serde_cbor v0.11.2
error: failed to run custom build command for `cidre v0.11.3`

Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-81362-483183951/source/target/release/build/cidre-5bfc87287549a064/build-script-build` (exit status: 101)
  --- stdout
  cargo:rustc-link-lib=clang_rt.osx
  cargo:rustc-link-search=/nix/store/qk20nysrc2170f1mal5k6r0axqn6jmfj-clang-wrapper-21.1.2/resource-root/lib/darwin
  cargo:rerun-if-changed=./pomace/

  --- stderr

  thread &#x27;main&#x27; (9279095) panicked at /nix/var/nix/builds/nix-81362-483183951/modrinth-app-unwrapped-0.10.21-vendor/cidre-0.11.3/build.rs:131:14:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: &quot;No such file or directory&quot; }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>
