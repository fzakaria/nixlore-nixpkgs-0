From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 10.18.2 -> 10.18.3
Date: Thu, 16 Oct 2025 01:27:31 +0000
Message-ID: <452264.c3408843503@nixpkgs.nixlore.dev>
In-Reply-To: <452264@nixpkgs.nixlore.dev>
References: <452264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452264#issuecomment-3408843503
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452264`
Commit: [`820af97af729cf05cad1aa3234c99222a07721ec`](https://github.com/NixOS/nixpkgs/commit/820af97af729cf05cad1aa3234c99222a07721ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/820af97af729cf05cad1aa3234c99222a07721ec..pull/452264/head))
Merge: [`0128f09f857bad8e29672e525cb70fe3fb8c3699`](https://github.com/NixOS/nixpkgs/commit/0128f09f857bad8e29672e525cb70fe3fb8c3699)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18544604277

---
### `x86_64-linux`

  :white_check_mark: 61 packages built:

- apache-answer
- atuin-desktop
- authelia
- bash-language-server
- bumpp
- changelogen
- cspell
- equibop
- equicord
- fedistar
- folo
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gale
- gitify
- heroic
- heroic-unwrapped
- home-assistant-custom-lovelace-modules.custom-sidebar
- homepage-dashboard
- homer
- immich
- immich-cli
- legcord
- memos
- moonlight
- n8n
- ni
- paperless-ngx
- paperless-ngx.dist
- pnpm (pnpm_10)
- pocket-id
- podman-desktop
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- renovate
- sftool-gui
- signal-desktop
- splayer
- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_16
- teleport_16.client
- teleport_18
- teleport_18.client
- typespec
- umami
- vencord
- vencord-web-extension
- vesktop
- vscode-extensions.eamodio.gitlens
- vscode-extensions.kilocode.kilo-code
- vue-language-server
- webcord-vencord
- youtube-music
- zipline

---
### `aarch64-linux`

  :x: 1 package failed to build:

- equibop

  :white_check_mark: 57 packages built:

- apache-answer
- atuin-desktop
- authelia
- bash-language-server
- bumpp
- changelogen
- cspell
- equicord
- fedistar
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gale
- gitify
- home-assistant-custom-lovelace-modules.custom-sidebar
- homepage-dashboard
- homer
- immich
- immich-cli
- legcord
- memos
- moonlight
- n8n
- ni
- paperless-ngx
- paperless-ngx.dist
- pnpm (pnpm_10)
- pocket-id
- podman-desktop
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- renovate
- sftool-gui
- signal-desktop
- splayer
- teleport (teleport_17)
- teleport.client (teleport_17.client)
- teleport_16
- teleport_16.client
- teleport_18
- teleport_18.client
- typespec
- umami
- vencord
- vencord-web-extension
- vesktop
- vscode-extensions.eamodio.gitlens
- vscode-extensions.kilocode.kilo-code
- vue-language-server
- webcord-vencord
- youtube-music
- zipline

---

Error logs: `aarch64-linux`

equibop
<pre>  • completed installing native dependencies
  • packaging       platform=linux arch=arm64 electron=38.2.2 appOutDir=dist/linux-arm64-unpacked
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=/nix/store/33vcxn37zzw3fmh0a9ln8qa66abadvnd-electron-unwrapped-38.2.2/libexec/electron expectedFile=electron-v38.2.2-linux-arm64.zip
  • copying Electron  source=/nix/store/33vcxn37zzw3fmh0a9ln8qa66abadvnd-electron-unwrapped-38.2.2/libexec/electron destination=/build/source/dist/linux-arm64-unpacked
  • Cannot detect repository by .git/config. Please specify &quot;repository&quot; in the package.json (https://docs.npmjs.com/files/package.json#repository).
Please see https://electron.build/publish
/build/source/build /build/source
----------------------------------------------------
Reading icns family from icon.icns...
 Extracting icons from icon.icns...
libicns: icns_get_image_info_for_type: Unable to parse icon type &#x27;icp4&#x27;
  Saved &#x27;ic11&#x27; element to icon_32x32x32.png.
libicns: icns_get_image_info_for_type: Unable to parse icon type &#x27;icp5&#x27;
  Saved &#x27;ic12&#x27; element to icon_64x64x32.png.
  Saved &#x27;ic07&#x27; element to icon_128x128x32.png.
  Saved &#x27;ic13&#x27; element to icon_256x256x32.png.
  Saved &#x27;ic08&#x27; element to icon_256x256x32.png.
  Saved &#x27;ic14&#x27; element to icon_512x512x32.png.
  Saved &#x27;ic09&#x27; element to icon_512x512x32.png.
/nix/store/3hinhazfa9ba69id3hz5nliska3c88k5-stdenv-linux/setup: line 260:   605 Segmentation fault         (core dumped) /nix/store/9qvpdzirfhwp8qvh15vn07i2698njp07-libicns-0.8.1-unstable-2022-04-10/bin/icns2png -x icon.icns</pre>
