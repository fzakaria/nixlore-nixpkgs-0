From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop: use electron-builder, update to electron_39, update license
Date: Thu, 08 Jan 2026 20:33:47 +0000
Message-ID: <474644.c3725669513@nixpkgs.nixlore.dev>
In-Reply-To: <474644@nixpkgs.nixlore.dev>
References: <474644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474644#issuecomment-3725669513
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474644`
Commit: [`87c357fa553c9e983fbf2d9056ffa20862d61554`](https://github.com/NixOS/nixpkgs/commit/87c357fa553c9e983fbf2d9056ffa20862d61554) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87c357fa553c9e983fbf2d9056ffa20862d61554..pull/474644/head))
Merge: [`0379ebdb1f9fed0fb2f3f045c71e2abaebefeccc`](https://github.com/NixOS/nixpkgs/commit/0379ebdb1f9fed0fb2f3f045c71e2abaebefeccc)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/20830433543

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
<pre>  • artifacts will be published if draft release exists  reason=CI detected
No VARIANT_PATH specified, using default variant configuration &#x27;element.io/release/build.json&#x27;:
appId: im.riot.app
name: element-desktop
productName: Element
description: Element: the future of secure communication
protocols: io.element.desktop,element
  • loaded configuration  file=/nix/build/nix-12945-3665022884/source/electron-builder.ts
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=39.2.3 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=darwin arch=x64 electron=39.2.3 appOutDir=dist/mac
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/build/nix-12945-3665022884/source/electron-dist/Electron.app destination=/nix/build/nix-12945-3665022884/source/dist/mac/Electron.app
  • executing @electron/fuses  electronPath=dist/mac/Element.app
  • skipped macOS code signing  reason=identity explicitly is set to null
✨  Done in 29.67s.
finished yarnBuildHook
error: missing required argument &#x27;dest&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- element-desktop

---

Error logs: `aarch64-darwin`

element-desktop
<pre>No VARIANT_PATH specified, using default variant configuration &#x27;element.io/release/build.json&#x27;:
appId: im.riot.app
name: element-desktop
productName: Element
description: Element: the future of secure communication
protocols: io.element.desktop,element
  • loaded configuration  file=/nix/build/nix-7082-528138950/source/electron-builder.ts
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=39.2.3 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=39.2.3 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/build/nix-7082-528138950/source/electron-dist/Electron.app destination=/nix/build/nix-7082-528138950/source/dist/mac-arm64/Electron.app
  • executing @electron/fuses  electronPath=dist/mac-arm64/Element.app
  • skipped macOS code signing  reason=identity explicitly is set to null
  • arm64 requires signing, but identity is set to null and signing is being skipped
✨  Done in 12.68s.
finished yarnBuildHook
error: missing required argument &#x27;dest&#x27;</pre>
