From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] napi-rs-cli_3: init at 3.7.4
Date: Tue, 27 Jan 2026 03:08:47 +0000
Message-ID: <484061.c3802826764@nixpkgs.nixlore.dev>
In-Reply-To: <484061@nixpkgs.nixlore.dev>
References: <484061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484061#issuecomment-3802826764
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484061`
Commit: `fad333891e9ade3da2aa2c938b8074e66bf95cf5`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- bitwarden-desktop
- draupnir
- matrix-appservice-discord
- matrix-appservice-irc
- matrix-hookshot
- matrix-sdk-crypto-nodejs
- mjolnir

  :white_check_mark: 1 package built:

- napi-rs-cli

---

Error logs: `x86_64-linux`

bitwarden-desktop
<pre>
&gt; @bitwarden/desktop-napi@0.1.0 build
&gt; napi build --js false

[DEPRECATED] napi.name is deprecated, use napi.binaryName instead.
[DEPRECATED] napi.triples is deprecated, use napi.targets instead.
Internal Error: Duplicate targets are not allowed: aarch64-apple-darwin
    at readNapiConfig (file:///nix/store/ss64s3qm40sykvsyfbavld270ic26rw7-napi-rs-cli-3.5.1/lib/napi-rs-cli/dist/cli.js:366:9)
    at async buildProject (file:///nix/store/ss64s3qm40sykvsyfbavld270ic26rw7-napi-rs-cli-3.5.1/lib/napi-rs-cli/dist/cli.js:1197:38)
    at async BuildCommand.execute (file:///nix/store/ss64s3qm40sykvsyfbavld270ic26rw7-napi-rs-cli-3.5.1/lib/napi-rs-cli/dist/cli.js:3564:20)
    at async BuildCommand.validateAndExecute (file:///nix/store/ss64s3qm40sykvsyfbavld270ic26rw7-napi-rs-cli-3.5.1/lib/napi-rs-cli/node_modules/clipanion/lib/advanced/Command.mjs:49:26)
    at async Cli.run (file:///nix/store/ss64s3qm40sykvsyfbavld270ic26rw7-napi-rs-cli-3.5.1/lib/napi-rs-cli/node_modules/clipanion/lib/advanced/Cli.mjs:227:24)
    at async Cli.runExit (file:///nix/store/ss64s3qm40sykvsyfbavld270ic26rw7-napi-rs-cli-3.5.1/lib/napi-rs-cli/node_modules/clipanion/lib/advanced/Cli.mjs:236:28)
npm error Lifecycle script `build` failed with error:
npm error code 1
npm error path /build/source/apps/desktop/desktop_native/napi
npm error workspace @bitwarden/desktop-napi@0.1.0
npm error location /build/source/apps/desktop/desktop_native/napi
npm error command failed
npm error command sh -c napi build --js false</pre>

matrix-sdk-crypto-nodejs
<pre>   Compiling tokio-stream v0.1.17
   Compiling ctr v0.9.2
   Compiling napi-build v2.2.3
   Compiling bs58 v0.5.1
   Compiling matrix-sdk-crypto-nodejs v0.0.0 (/build/source)
   Compiling napi-derive-backend v1.0.75
   Compiling ctor v0.2.9
   Compiling napi-sys v2.4.0
   Compiling napi v2.16.17
   Compiling napi-derive v2.16.13
   Compiling ruma v0.12.3
   Compiling matrix-sdk-crypto v0.9.0
   Compiling matrix-sdk-base v0.9.0
   Compiling rusqlite v0.32.1
   Compiling deadpool-sqlite v0.9.0
   Compiling matrix-sdk-sqlite v0.9.0
    Finished `release` profile [optimized] target(s) in 5m 54s
\buildPhase completed in 5 minutes 57 seconds
Running phase: installPhase
cp: cannot stat &#x27;index.js&#x27;: No such file or directory</pre>
