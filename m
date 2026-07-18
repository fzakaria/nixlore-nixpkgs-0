From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.15.0 -> 8.18.0
Date: Sat, 18 Jul 2026 15:13:44 +0000
Message-ID: <538739.c5011767617@nixpkgs.nixlore.dev>
In-Reply-To: <538739@nixpkgs.nixlore.dev>
References: <538739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538739#issuecomment-5011767617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked the commit to current nixos-unstable and it does not work for me on:

```
signal-desktop> $ node scripts/generate-emoji-data.mjs
signal-desktop> file:///build/source/scripts/utils/assert.mjs:12
signal-desktop>     throw new TypeError(message);
signal-desktop>           ^
signal-desktop>
signal-desktop> TypeError: Unexpected invalid emoji
signal-desktop>     at assert (file:///build/source/scripts/utils/assert.mjs:12:11)
signal-desktop>     at file:///build/source/scripts/generate-emoji-data.mjs:210:3
signal-desktop>     at ModuleJob.run (node:internal/modules/esm/module_job:439:25)
signal-desktop>     at async node:internal/modules/esm/loader:643:26
signal-desktop>     at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:101:5)
signal-desktop>
signal-desktop> Node.js v24.18.0
signal-desktop> [ELIFECYCLE] Command failed with exit code 1.
signal-desktop> ERROR: "build:emoji-data" exited with 1.
signal-desktop> [ELIFECYCLE] Command failed with exit code 1.
signal-desktop> ERROR: "generate:phase-0" exited with 1.
signal-desktop> [ELIFECYCLE] Command failed with exit code 1.
signal-desktop>
signal-desktop> ERROR: 'pnpm run generate' failed
signal-desktop>
signal-desktop> Here are a few things you can try, depending on the error:
signal-desktop> 1. Make sure your build script (generate) exists
signal-desktop>    If there isnt one, set `dontPnpmBuild = true`.
signal-desktop>
```
