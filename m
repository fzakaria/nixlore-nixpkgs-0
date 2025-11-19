From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-extensions.eamodio.gitlens
Date: Wed, 19 Nov 2025 00:29:21 +0000
Message-ID: <462082.c3550028662@nixpkgs.nixlore.dev>
In-Reply-To: <462082@nixpkgs.nixlore.dev>
References: <462082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462082#issuecomment-3550028662
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor @matteo-pacini

it still failed to build on master
```

user in Mac in nixpkgs on  master took 10s
❯ nix build .#vscode-extensions.eamodio.gitlens
error: builder for '/nix/store/hjj9l00qc1d2xs3gl2f1lsfpk699yx8d-gitlens-17.7.1.zip.drv' failed with exit code 1;
       last 25 log lines:
       >       at Function._load (node:internal/modules/cjs/loader:1263:12)
       >       at TracingChannel.traceSync (node:diagnostics_channel:328:14)
       >       at wrapModuleLoad (node:internal/modules/cjs/loader:237:24)
       >       at Module.require (node:internal/modules/cjs/loader:1463:12)
       >       at require (node:internal/modules/helpers:147:16)
       >       at Object.<anonymous> (/nix/var/nix/builds/nix-build-gitlens-17.7.1.zip.drv-0/b/source/node_modules/.pnpm/@swc+core@1.13.21_@swc+helpers@0.5.17/node_modules/@swc/core/index.js:49:17)
       >
       >   ERROR in composer.js
       >   composer.js from Terser plugin
       >   Failed to load native binding
       >   Error: Failed to load native binding
       >       at Object.<anonymous> (/nix/var/nix/builds/nix-build-gitlens-17.7.1.zip.drv-0/b/source/node_modules/.pnpm/@swc+core@1.13.21_@swc+helpers@0.5.17/node_modules/@swc/core/binding.js:333:11)
       >       at Module._compile (node:internal/modules/cjs/loader:1706:14)
       >       at Object..js (node:internal/modules/cjs/loader:1839:10)
       >       at Module.load (node:internal/modules/cjs/loader:1441:32)
       >       at Function._load (node:internal/modules/cjs/loader:1263:12)
       >       at TracingChannel.traceSync (node:diagnostics_channel:328:14)
       >       at wrapModuleLoad (node:internal/modules/cjs/loader:237:24)
       >       at Module.require (node:internal/modules/cjs/loader:1463:12)
       >       at require (node:internal/modules/helpers:147:16)
       >       at Object.<anonymous> (/nix/var/nix/builds/nix-build-gitlens-17.7.1.zip.drv-0/b/source/node_modules/.pnpm/@swc+core@1.13.21_@swc+helpers@0.5.17/node_modules/@swc/core/index.js:49:17)
       >
       >   webviews compiled with 9 errors and 12 warnings in 48378 ms
       >  ELIFECYCLE  Command failed with exit code 1.
       > \ ERROR  npm failed with exit code 1
       For full logs, run 'nix log /nix/store/hjj9l00qc1d2xs3gl2f1lsfpk699yx8d-gitlens-17.7.1.zip.drv'.
error: 1 dependencies of derivation '/nix/store/zxp5w4bg5jfc6a9l3gw84xlsgmqrbkbx-vscode-extension-gitlens-17.7.1.drv' failed to build
user in Mac in nixpkgs on  master took 3m0s
❯ git log|head
commit 225bffcec8104e19a69efdf52c2395e3f00fd1c5
Merge: c0850b493934 38c25ffe12d6
Author: Fabian Affolter <mail@fabian-affolter.ch>
Date:   Wed Nov 19 00:11:02 2025 +0000

    python3Packages.py-ocsf-models: 0.7.1 -> 0.8.0 (#462868)

```
