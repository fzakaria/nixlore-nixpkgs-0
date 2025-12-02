From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modrinth-app-unwrapped: 0.10.5 -> 0.10.23
Date: Tue, 02 Dec 2025 00:51:51 +0000
Message-ID: <466573.c3599621871@nixpkgs.nixlore.dev>
In-Reply-To: <466573@nixpkgs.nixlore.dev>
References: <466573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466573#issuecomment-3599621871
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466573`
Commit: `f3cab1d025e4f42318d3eb35c678d18b9d120132`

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
  Time:    25.118s
Failed:    @modrinth/app-frontend#build

 ERROR  run failed: command  exited (1)
       Error beforeBuildCommand `pnpm turbo run build --filter=@modrinth/app-frontend` failed with exit code 1</pre>

---

Error logs: `x86_64-darwin`

modrinth-app-unwrapped
<pre>  ** BUILD FAILED **

  The following build commands failed:
  (0 failures)
  cargo:rustc-link-search=native=/nix/var/nix/builds/nix-9778-2923930197/source/target/x86_64-apple-darwin/release/build/cidre-2cb7e0ce0c74699f/out/Release

  --- stderr
  warning: unhandled Platform key FamilyDisplayName
  warning: object version 55 may be unsupported
  warning: unhandled NativeTarget key packageProductDependencies
  warning: unhandled NativeTarget key packageProductDependencies
  warning: unhandled NativeTarget key packageProductDependencies
  warning: unhandled NativeTarget key packageProductDependencies
  warning: unhandled NativeTarget key packageProductDependencies

  thread &#x27;main&#x27; (9577956) panicked at /nix/var/nix/builds/nix-9778-2923930197/modrinth-app-unwrapped-0.10.21-vendor/cidre-0.11.3/build.rs:145:5:
  assertion failed: status.success()
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

---

Error logs: `aarch64-darwin`

modrinth-app-unwrapped
<pre>  ** BUILD FAILED **

  The following build commands failed:
  (0 failures)
  cargo:rustc-link-search=native=/nix/var/nix/builds/nix-9778-2923930198/source/target/aarch64-apple-darwin/release/build/cidre-a1dc4a9cb8df3f95/out/Release

  --- stderr
  warning: unhandled Platform key FamilyDisplayName
  warning: object version 55 may be unsupported
  warning: unhandled NativeTarget key packageProductDependencies
  warning: unhandled NativeTarget key packageProductDependencies
  warning: unhandled NativeTarget key packageProductDependencies
  warning: unhandled NativeTarget key packageProductDependencies
  warning: unhandled NativeTarget key packageProductDependencies

  thread &#x27;main&#x27; (9545354) panicked at /nix/var/nix/builds/nix-9778-2923930198/modrinth-app-unwrapped-0.10.21-vendor/cidre-0.11.3/build.rs:145:5:
  assertion failed: status.success()
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>
