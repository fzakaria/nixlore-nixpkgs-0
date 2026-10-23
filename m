From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf: 1.0.0-beta.18 -> 1.0.0-beta.21
Date: Fri, 23 Oct 2026 19:34:05 +0000
Message-ID: <577955.c6373144739@nixpkgs.nixlore.dev>
In-Reply-To: <577955@nixpkgs.nixlore.dev>
References: <577955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577955#issuecomment-6373144739
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577955`
Commit: `f86536e8e6ca85980f6353e90b25e1985016107e`

---
### `x86_64-linux`

  ✅ 1 package built:

- cf

---
### `aarch64-linux`

  ✅ 1 package built:

- cf

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- cf

---

cf
<pre>node_modules/.pnpm/@vitest+ui@5.0.5_vitest@5.0.5/node_modules/@vitest/ui/node_modules/.bin/vitest: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/sh&quot;
node_modules/.pnpm/@bytecodealliance+jco-transpile@0.20.0/node_modules/@bytecodealliance/jco-transpile/node_modules/.bin/wasm-ctor-eval: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/sh&quot;
node_modules/.pnpm/@bytecodealliance+jco-transpile@0.20.0/node_modules/@bytecodealliance/jco-transpile/node_modules/.bin/wasm-merge: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/sh&quot;
node_modules/.pnpm/@bytecodealliance+jco-transpile@0.20.0/node_modules/@bytecodealliance/jco-transpile/node_modules/.bin/wasm-reduce: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/sh&quot;
node_modules/.pnpm/@bytecodealliance+jco-transpile@0.20.0/node_modules/@bytecodealliance/jco-transpile/node_modules/.bin/wasm-metadce: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/sh&quot;
node_modules/.pnpm/@bytecodealliance+jco-transpile@0.20.0/node_modules/@bytecodealliance/jco-transpile/node_modules/.bin/wasm-shell: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/sh&quot;
node_modules/.pnpm/@bytecodealliance+jco-transpile@0.20.0/node_modules/@bytecodealliance/jco-transpile/node_modules/.bin/wasm-as: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/sh&quot;
node_modules/.pnpm/@bytecodealliance+jco-transpile@0.20.0/node_modules/@bytecodealliance/jco-transpile/node_modules/.bin/wasm-opt: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/sh&quot;
node_modules/.pnpm/@bytecodealliance+jco-transpile@0.20.0/node_modules/@bytecodealliance/jco-transpile/node_modules/.bin/wasm-dis: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/sh&quot;
node_modules/.pnpm/@bytecodealliance+jco-transpile@0.20.0/node_modules/@bytecodealliance/jco-transpile/node_modules/.bin/wasm2js: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/sh&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
/nix/var/nix/builds/nix-26034-2644850682/source/packages/cli/node_modules/.bin/vp: line 30: sed: command not found
/nix/var/nix/builds/nix-26034-2644850682/source/packages/cli/node_modules/.bin/vp: line 50: cd: : No such file or directory
Error: ERR_PNPM_RECURSIVE_EXEC_FIRST_FAIL

  x &quot;pnpm recursive exec&quot; failed in /nix/var/nix/builds/nix-26034-2644850682/
  | source/packages/cli
</pre>
