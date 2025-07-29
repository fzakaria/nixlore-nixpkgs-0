From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.103.0 -> 1.104.1
Date: Tue, 29 Jul 2025 09:42:53 +0000
Message-ID: <429198.c3131585135@nixpkgs.nixlore.dev>
In-Reply-To: <429198@nixpkgs.nixlore.dev>
References: <429198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429198#issuecomment-3131585135
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429198`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/16591828002

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- n8n

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- n8n

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- n8n

---

Error logs: `x86_64-darwin`

n8n
<pre>@n8n/chat:build:  8: 0x100c77a85 v8::internal::HeapAllocator::AllocateRawWithLightRetrySlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/rn17ypna061gf9l94m8dcq4n6jwi2qmx-nodejs-22.17.0/bin/node]
@n8n/chat:build:  9: 0x100c78245 v8::internal::HeapAllocator::AllocateRawWithRetryOrFailSlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/nix/store/rn17ypna061gf9l94m8dcq4n6jwi2qmx-nodejs-22.17.0/bin/node]
@n8n/chat:build: 10: 0x100c58b43 v8::internal::Factory::NewFillerObject(int, v8::internal::AllocationAlignment, v8::internal::AllocationType, v8::internal::AllocationOrigin) [/nix/store/rn17ypna061gf9l94m8dcq4n6jwi2qmx-nodejs-22.17.0/bin/node]
@n8n/chat:build: 11: 0x10112ebc9 v8::internal::Runtime_AllocateInYoungGeneration(int, unsigned long*, v8::internal::Isolate*) [/nix/store/rn17ypna061gf9l94m8dcq4n6jwi2qmx-nodejs-22.17.0/bin/node]
@n8n/chat:build: 12: 0x1016301f6 Builtins_CEntry_Return1_ArgvOnStack_NoBuiltinExit [/nix/store/rn17ypna061gf9l94m8dcq4n6jwi2qmx-nodejs-22.17.0/bin/node]
@n8n/chat:build: 13: 0x11823e7ee
@n8n/chat:build: 14: 0x117efc602
@n8n/chat:build:  ELIFECYCLE  Command failed with exit code 1.
@n8n/chat:build:  ELIFECYCLE  Command failed with exit code 1.
@n8n/chat:build: ERROR: command finished with error: command (/nix/build/nix-build-n8n-1.104.1.drv-8879-1619557649/source/packages/frontend/@n8n/chat) /nix/store/zk5x54d2fhw5g2khx63swxmihji3vh59-pnpm-10.13.1/bin/pnpm run build exited (1)
@n8n/chat#build: command (/nix/build/nix-build-n8n-1.104.1.drv-8879-1619557649/source/packages/frontend/@n8n/chat) /nix/store/zk5x54d2fhw5g2khx63swxmihji3vh59-pnpm-10.13.1/bin/pnpm run build exited (1)

 Tasks:    26 successful, 28 total
Cached:    0 cached, 28 total
  Time:    6m45.353s
Failed:    @n8n/chat#build

    ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)
 ELIFECYCLE  Command failed with exit code 1.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- n8n

---

Error logs: `aarch64-darwin`

n8n
<pre>@n8n/chat:build: 44: 0x104802d30 uv__io_poll [/nix/store/y1czw9fryif402z8lkv3fc0dfysqgic7-libuv-1.51.0/lib/libuv.1.dylib]
@n8n/chat:build: 45: 0x1047ed8ec uv_run [/nix/store/y1czw9fryif402z8lkv3fc0dfysqgic7-libuv-1.51.0/lib/libuv.1.dylib]
@n8n/chat:build: 46: 0x10082b8c8 node::SpinEventLoopInternal(node::Environment*) [/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node]
@n8n/chat:build: 47: 0x10097c860 node::NodeMainInstance::Run() [/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node]
@n8n/chat:build: 48: 0x1008ddcc4 node::Start(int, char**) [/nix/store/s7dd5qi3fzjj8q5mmygi8pasp91n727c-nodejs-22.17.0/bin/node]
@n8n/chat:build: 49: 0x19786b154 start [/usr/lib/dyld]
@n8n/chat:build:  ELIFECYCLE  Command failed with exit code 1.
@n8n/chat:build:  ELIFECYCLE  Command failed with exit code 1.
@n8n/chat:build: ERROR: command finished with error: command (/nix/build/nix-build-n8n-1.104.1.drv-4274-3153940948/source/packages/frontend/@n8n/chat) /nix/store/isv167vwnbhbpa7pkibshpd31w9d1ah1-pnpm-10.13.1/bin/pnpm run build exited (1)
@n8n/chat#build: command (/nix/build/nix-build-n8n-1.104.1.drv-4274-3153940948/source/packages/frontend/@n8n/chat) /nix/store/isv167vwnbhbpa7pkibshpd31w9d1ah1-pnpm-10.13.1/bin/pnpm run build exited (1)

 Tasks:    26 successful, 28 total
Cached:    0 cached, 28 total
  Time:    3m23.209s
Failed:    @n8n/chat#build

    ...Finishing writing to cache...
>   ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)
 ELIFECYCLE  Command failed with exit code 1.</pre>
