From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: fix build on darwin
Date: Tue, 30 Jun 2026 03:06:43 +0000
Message-ID: <536602.c4839492562@nixpkgs.nixlore.dev>
In-Reply-To: <536602@nixpkgs.nixlore.dev>
References: <536602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536602#issuecomment-4839492562
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 536602`
Commit: [`2a663a3c3a403299de66c77c4d2b87fbef7b0f5e`](https://github.com/NixOS/nixpkgs/commit/2a663a3c3a403299de66c77c4d2b87fbef7b0f5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a663a3c3a403299de66c77c4d2b87fbef7b0f5e..pull/536602/head))
Merge: [`4a6e9bb810f3599c3b1ce4c951d40e2961460fc9`](https://github.com/NixOS/nixpkgs/commit/4a6e9bb810f3599c3b1ce4c951d40e2961460fc9)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/28417102307

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wrangler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wrangler

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wrangler

---

Error logs: `aarch64-darwin`

wrangler
<pre>&gt; node -r esbuild-register ../../tools/clean/clean.ts wrangler-dist miniflare-dist emitted-types

CLI Building entry: src/cli.ts
CLI Using tsconfig: tsconfig.json
CLI tsup v8.3.0
CLI Using tsup config: /nix/build/nix-44981-2368159255/source/packages/wrangler/tsup.config.ts
CLI Target: esnext
CJS Build start
DTS Build start
&quot;ReadStream&quot; is imported from external module &quot;tty&quot; but never used in &quot;wrangler-dist/cli.js&quot;.
&quot;createRequire&quot; is imported from external module &quot;module&quot; but never used in &quot;wrangler-dist/cli.js&quot;.
(node:59702) Warning: File descriptor 21 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
DTS ⚡️ Build success in 23141ms
DTS wrangler-dist/cli.d.ts 125.68 KB
AggregateError: EBADF: bad file descriptor, fstat
    at FSReqCallback.readFileAfterClose [as oncomplete] (node:internal/fs/read/context:52:21)
/nix/build/nix-44981-2368159255/source/packages/wrangler:
 ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  wrangler@4.93.0 build: `pnpm run clean &amp;&amp; pnpm tsup &amp;&amp; pnpm run generate-json-schema`
Exit status 1</pre>
