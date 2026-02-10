From: "dev-zero" <dev-zero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: element-desktop
Date: Tue, 10 Feb 2026 10:15:43 +0000
Message-ID: <485589.c3876679315@nixpkgs.nixlore.dev>
In-Reply-To: <485589@nixpkgs.nixlore.dev>
References: <485589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485589#issuecomment-3876679315
X-GitHub-Login: dev-zero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~ ❯ nix build github:nixos/nixpkgs/refs/pull/486275/head#element-desktop
error: Cannot build '/nix/store/jp2rg9ivmsj4blplyg004g89bz2agyjn-element-desktop-1.12.9.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/q597mzssq8hxzsw51hrylr0pk2l1p09k-element-desktop-1.12.9
       Last 25 log lines:
       > description: Element: the future of secure communication
       > protocols: io.element.desktop,element
       >   • loaded configuration  file=/nix/var/nix/builds/nix-30398-4180327413/source/electron-builder.ts
       >   • writing effective config  file=dist/builder-effective-config.yaml
       >   • executing @electron/rebuild  electronVersion=39.4.0 arch=x64 buildFromSource=false workspaceRoot=/nix/var/nix/builds/nix-30398-4180327413/source projectDir=./ appDir=./
       >   • installing native dependencies  arch=x64
       >   • completed installing native dependencies
       >   • packaging       platform=darwin arch=x64 electron=39.4.0 appOutDir=dist/mac
       >   • using custom unpacked Electron distribution  electronDist=electron-dist
       >   • copying unpacked Electron  source=/nix/var/nix/builds/nix-30398-4180327413/source/electron-dist/Electron.app destination=/nix/var/nix/builds/nix-30398-4180327413/source/dist/mac/Electron.app
       >   • could not find package matching version  pkgName=@types/node version=^22.10.3 parentPath=/nix/var/nix/builds/nix-30398-4180327413/source/node_modules/png-to-ico
       >   • could not find package matching version  pkgName=@types/pg-pool version=2.0.6 parentPath=/nix/var/nix/builds/nix-30398-4180327413/source/node_modules/@opentelemetry/instrumentation-pg
       >   ⨯ Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.  failedTask=build stackTrace=Error: Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.
       >     at Object.<anonymous> (/nix/var/nix/builds/nix-30398-4180327413/source/node_modules/app-builder-lib/src/util/macosIconComposer.ts:15:38)
       >     at Module._compile (node:internal/modules/cjs/loader:1761:14)
       >     at Object..js (node:internal/modules/cjs/loader:1893:10)
       >     at Module.load (node:internal/modules/cjs/loader:1481:32)
       >     at Module._load (node:internal/modules/cjs/loader:1300:12)
       >     at TracingChannel.traceSync (node:diagnostics_channel:328:14)
       >     at wrapModuleLoad (node:internal/modules/cjs/loader:245:24)
       >     at Module.require (node:internal/modules/cjs/loader:1504:12)
       >     at require (node:internal/modules/helpers:152:16)
       >     at Object.<anonymous> (/nix/var/nix/builds/nix-30398-4180327413/source/node_modules/app-builder-lib/src/platformPackager.ts:51:1)
       > error Command failed with exit code 1.
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run:
         nix log /nix/store/jp2rg9ivmsj4blplyg004g89bz2agyjn-element-desktop-1.12.9.drv
```
on `x86_64-darwin`, though.
