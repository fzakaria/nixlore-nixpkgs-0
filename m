From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop: use electron-builder, update to electron_39, update license
Date: Thu, 08 Jan 2026 19:57:00 +0000
Message-ID: <474644.c3725515183@nixpkgs.nixlore.dev>
In-Reply-To: <474644@nixpkgs.nixlore.dev>
References: <474644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474644#issuecomment-3725515183
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474644`
Commit: [`eef2d3cbb5673326e30a3d998d55f0ecc1687911`](https://github.com/NixOS/nixpkgs/commit/eef2d3cbb5673326e30a3d998d55f0ecc1687911) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eef2d3cbb5673326e30a3d998d55f0ecc1687911..pull/474644/head))
Merge: [`24b141bc6a828dc186a7a9dbcd190ff902f6792f`](https://github.com/NixOS/nixpkgs/commit/24b141bc6a828dc186a7a9dbcd190ff902f6792f)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/20829334046

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- element-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- element-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- element-desktop

---

Error logs: `x86_64-darwin`

element-desktop
<pre>appId: im.riot.app
name: element-desktop
productName: Element
description: Element: the future of secure communication
protocols: io.element.desktop,element
  • loaded configuration  file=/nix/build/nix-13791-1347352226/source/electron-builder.ts
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=39.2.3 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=darwin arch=x64 electron=39.2.3 appOutDir=dist/mac
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/build/nix-13791-1347352226/source/electron-dist/Electron.app destination=/nix/build/nix-13791-1347352226/source/dist/mac/Electron.app
  • executing @electron/fuses  electronPath=dist/mac/Element.app
  • skipped macOS application code signing  reason=cannot find valid &quot;Developer ID Application&quot; identity or custom non-Apple code signing certificate, it could cause some undefined behaviour, e.g. macOS localized description not visible, see https://electron.build/code-signing allIdentities=     0 identities found
                                                Valid identities only
     0 valid identities found
✨  Done in 49.73s.
finished yarnBuildHook
error: missing required argument &#x27;dest&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- element-desktop

---

Error logs: `aarch64-darwin`

element-desktop
<pre>productName: Element
description: Element: the future of secure communication
protocols: io.element.desktop,element
  • loaded configuration  file=/nix/build/nix-12754-2722790467/source/electron-builder.ts
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=39.2.3 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=39.2.3 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/build/nix-12754-2722790467/source/electron-dist/Electron.app destination=/nix/build/nix-12754-2722790467/source/dist/mac-arm64/Electron.app
  • executing @electron/fuses  electronPath=dist/mac-arm64/Element.app
  • falling back to ad-hoc signature for macOS application code signing
  • signing         file=dist/mac-arm64/Element.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=none
  ⨯ spawn codesign ENOENT  failedTask=build stackTrace=Error: spawn codesign ENOENT
    at Process.ChildProcess._handle.onexit (node:internal/child_process:286:19)
    at onErrorNT (node:internal/child_process:484:16)
    at processTicksAndRejections (node:internal/process/task_queues:89:21)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
