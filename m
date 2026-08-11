From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxfmt: 0.61.0 -> 0.68.0
Date: Tue, 11 Aug 2026 03:46:21 +0000
Message-ID: <546891.c5248743041@nixpkgs.nixlore.dev>
In-Reply-To: <546891@nixpkgs.nixlore.dev>
References: <546891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546891#issuecomment-5248743041
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546891`
Commit: `c8deb6dfae6118701997d512352d883988c33bd5`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- oxfmt
- vscode-extensions.oxc.oxc-vscode

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- oxfmt
- vscode-extensions.oxc.oxc-vscode

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- oxfmt
- vscode-extensions.oxc.oxc-vscode

---

oxfmt
<pre>   Compiling json-strip-comments v3.1.2
   Compiling oxc-toml v0.14.6
   Compiling simdutf8 v0.1.5
    Finished `release` profile [optimized] target(s) in 2m 37s
Internal Error: spawn EPERM
    at ChildProcess.spawn (node:internal/child_process:441:11)
    at spawn (node:child_process:796:9)
    at execFile (node:child_process:349:17)
    at file:///nix/var/nix/builds/nix-85167-2395877484/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:1654:3
    at new Promise (&lt;anonymous&gt;)
    at executeProcessIncarnationCommand (file:///nix/var/nix/builds/nix-85167-2395877484/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:1653:9)
    at readPosixProcessIncarnation (file:///nix/var/nix/builds/nix-85167-2395877484/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:1639:26)
    at readProcessIncarnation (file:///nix/var/nix/builds/nix-85167-2395877484/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:1602:9)
    at getCurrentProcessIncarnation (file:///nix/var/nix/builds/nix-85167-2395877484/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:1466:16)
    at acquireReconciliationLock (file:///nix/var/nix/builds/nix-85167-2395877484/source/node_modules/.pnpm/@napi-rs+cli@3.8.2_@emnapi+core@2.0.0-alpha.3_@types+node@24.1.0/node_modules/@napi-rs/cli/dist/cli.js:826:62)
 ELIFECYCLE  Command failed with exit code 1.
 ELIFECYCLE  Command failed with exit code 1.
/nix/var/nix/builds/nix-85167-2395877484/source/apps/oxfmt:
 ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  oxfmt-app@0.62.0 build: `pnpm run build-napi-release &amp;&amp; pnpm run build-js`
Exit status 1</pre>
