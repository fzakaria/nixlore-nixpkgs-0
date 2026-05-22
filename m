From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Fri, 22 May 2026 11:22:55 +0000
Message-ID: <522703.c4518210847@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4518210847
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522703 -p n8n -p autobrr`
Commit: [`4c84d0a0beeb50076f8d9df5e0bf08db36f620c8`](https://github.com/NixOS/nixpkgs/commit/4c84d0a0beeb50076f8d9df5e0bf08db36f620c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c84d0a0beeb50076f8d9df5e0bf08db36f620c8..pull/522703/head))
Merge: [`3d34884e4500005d4baadf082502a0b881b4fcd9`](https://github.com/NixOS/nixpkgs/commit/3d34884e4500005d4baadf082502a0b881b4fcd9)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/26283163263

---
### `x86_64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- autobrr
- n8n

---

Error logs: `x86_64-darwin`

n8n
<pre>n8n:build:  5: 0x102bb57e7 v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags)::$_1::operator()() const [/nix/store/jni6dbiv7ihywbp70zix5g8nx9akmcn3-nodejs-slim-24.15.0/bin/node]
n8n:build:  6: 0x102bb506d void heap::base::Stack::SetMarkerAndCallbackImpl&lt;v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags)::$_1&gt;(heap::base::Stack*, void*, void const*) [/nix/store/jni6dbiv7ihywbp70zix5g8nx9akmcn3-nodejs-slim-24.15.0/bin/node]
n8n:build:  7: 0x10368fea8 PushAllRegistersAndIterateStack [/nix/store/jni6dbiv7ihywbp70zix5g8nx9akmcn3-nodejs-slim-24.15.0/bin/node]
n8n:build:  8: 0x102b9a128 v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags) [/nix/store/jni6dbiv7ihywbp70zix5g8nx9akmcn3-nodejs-slim-24.15.0/bin/node]
n8n:build:  9: 0x102b8c9c9 v8::internal::HeapAllocator::AllocateRawWithRetryOrFailSlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/jni6dbiv7ihywbp70zix5g8nx9akmcn3-nodejs-slim-24.15.0/bin/node]
n8n:build: 10: 0x102b68b37 v8::internal::Factory::NewFillerObject(int, v8::internal::AllocationAlignment, v8::internal::AllocationType, v8::internal::AllocationOrigin) [/nix/store/jni6dbiv7ihywbp70zix5g8nx9akmcn3-nodejs-slim-24.15.0/bin/node]
n8n:build: 11: 0x1030c0f6a v8::internal::Runtime_AllocateInYoungGeneration(int, unsigned long*, v8::internal::Isolate*) [/nix/store/jni6dbiv7ihywbp70zix5g8nx9akmcn3-nodejs-slim-24.15.0/bin/node]
n8n:build: 12: 0x103766836 Builtins_CEntry_Return1_ArgvOnStack_NoBuiltinExit [/nix/store/jni6dbiv7ihywbp70zix5g8nx9akmcn3-nodejs-slim-24.15.0/bin/node]
n8n:build:  ELIFECYCLE  Command failed with exit code 134.
 ERROR  n8n#build: command (/nix/build/nix-6780-1876986994/source/packages/cli) /nix/store/1gd9q2hpcbdy58n21r8h1k6rzprpwcqb-pnpm-10.33.4/bin/pnpm run build exited (134)

 Tasks:    43 successful, 44 total
Cached:    0 cached, 44 total
  Time:    10m46.543s
Failed:    n8n#build

    ...Finishing writing to cache...
&gt;   ...Finishing writing to cache...
 ERROR  run failed: command  exited (134)
 ELIFECYCLE  Command failed with exit code 134.</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- autobrr
- n8n

---

Error logs: `aarch64-darwin`

n8n
<pre>n8n:build: 240: 0x1008ccd34 node::builtins::BuiltinLoader::CompileAndCall(v8::Local&lt;v8::Context&gt;, char const*, node::Realm*) [/nix/store/4366l8b6kz1f2sxq6243rfs53grc73zz-nodejs-slim-24.15.0/bin/node]
n8n:build: 241: 0x1009b3554 node::Realm::ExecuteBootstrapper(char const*) [/nix/store/4366l8b6kz1f2sxq6243rfs53grc73zz-nodejs-slim-24.15.0/bin/node]
n8n:build: 242: 0x1008a28bc node::StartExecution(node::Environment*, char const*) [/nix/store/4366l8b6kz1f2sxq6243rfs53grc73zz-nodejs-slim-24.15.0/bin/node]
n8n:build: 243: 0x1008a282c node::StartExecution(node::Environment*, std::__1::function&lt;v8::MaybeLocal&lt;v8::Value&gt; (node::StartExecutionCallbackInfoWithModule const&amp;)&gt;) [/nix/store/4366l8b6kz1f2sxq6243rfs53grc73zz-nodejs-slim-24.15.0/bin/node]
n8n:build: 244: 0x1007e7e94 node::LoadEnvironment(node::Environment*, std::__1::function&lt;v8::MaybeLocal&lt;v8::Value&gt; (node::StartExecutionCallbackInfoWithModule const&amp;)&gt;, std::__1::function&lt;void (node::Environment*, v8::Local&lt;v8::Value&gt;, v8::Local&lt;v8::Value&gt;)&gt;) [/nix/store/4366l8b6kz1f2sxq6243rfs53grc73zz-nodejs-slim-24.15.0/bin/node]
n8n:build: 245: 0x10095c61c node::NodeMainInstance::Run() [/nix/store/4366l8b6kz1f2sxq6243rfs53grc73zz-nodejs-slim-24.15.0/bin/node]
n8n:build: 246: 0x1008a6c44 node::Start(int, char**) [/nix/store/4366l8b6kz1f2sxq6243rfs53grc73zz-nodejs-slim-24.15.0/bin/node]
n8n:build: 247: 0x1844e2b98 start [/usr/lib/dyld]
n8n:build:  ELIFECYCLE  Command failed with exit code 134.
 ERROR  n8n#build: command (/nix/build/nix-3427-168700643/source/packages/cli) /nix/store/3ygfga6470hpqzxkid2jnh50ikzr4b26-pnpm-10.33.4/bin/pnpm run build exited (134)

 Tasks:    43 successful, 44 total
Cached:    0 cached, 44 total
  Time:    6m13.449s
Failed:    n8n#build

    ...Finishing writing to cache...
&gt;   ...Finishing writing to cache...
 ERROR  run failed: command  exited (134)
 ELIFECYCLE  Command failed with exit code 134.</pre>
