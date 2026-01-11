From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop: use electron-builder, update to electron_39, update license
Date: Sun, 11 Jan 2026 00:55:53 +0000
Message-ID: <474644.c3733771568@nixpkgs.nixlore.dev>
In-Reply-To: <474644@nixpkgs.nixlore.dev>
References: <474644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474644#issuecomment-3733771568
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474644`
Commit: [`30681a83e67293c8be46f83cc7a95cdc0e2c4ba7`](https://github.com/NixOS/nixpkgs/commit/30681a83e67293c8be46f83cc7a95cdc0e2c4ba7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30681a83e67293c8be46f83cc7a95cdc0e2c4ba7..pull/474644/head))
Merge: [`495ea611d3f4c7a7ba5d6c049638a57618213bca`](https://github.com/NixOS/nixpkgs/commit/495ea611d3f4c7a7ba5d6c049638a57618213bca)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/20886846535

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474644-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/dii4l2j9afqkbabjhn0h6l2n78wc180i-element-desktop-1.12.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474644-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/sy9n95wad1yy1lm9j711ra8h1l14kify-element-desktop-1.12.7
```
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
<pre>Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Copying &#x27;/nix/store/q7qcx7nn5g7ql7x09a07pzcl709v2r66-element-desktop.desktop/share/applications/element-desktop.desktop&#x27; into &#x27;/nix/store/85f4b4zhfni1dpna2m2wlf2mq6cchgfr-element-desktop-1.12.7/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
desktopToDarwinBundle: Application bundles do not understand desktop entry field codes. Changed &#x27;element-desktop %u&#x27; to &#x27;element-desktop&#x27;.
desktopToDarwinBundle: using scalable icon scalable for size 16
desktopToDarwinBundle: using scalable icon scalable for size 16@2
desktopToDarwinBundle: using scalable icon scalable for size 32
desktopToDarwinBundle: using scalable icon scalable for size 32@2
desktopToDarwinBundle: using scalable icon scalable for size 128
desktopToDarwinBundle: using scalable icon scalable for size 128@2
desktopToDarwinBundle: using scalable icon scalable for size 256
desktopToDarwinBundle: using scalable icon scalable for size 256@2
desktopToDarwinBundle: using scalable icon scalable for size 512
desktopToDarwinBundle: using scalable icon scalable for size 512@2
Warning: no icons were found. Creating an empty icon for element.icns.
ln: failed to create symbolic link &#x27;/nix/store/85f4b4zhfni1dpna2m2wlf2mq6cchgfr-element-desktop-1.12.7/Applications/Element.app/Contents/MacOS/Element&#x27;: File exists</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- element-desktop

---

Error logs: `aarch64-darwin`

element-desktop
<pre>Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Copying &#x27;/nix/store/9cbv7wbx5jy7w4vdpg5prkzhrq9q3n6r-element-desktop.desktop/share/applications/element-desktop.desktop&#x27; into &#x27;/nix/store/dp9gjndc5mlmnr51fqryxspf1wjdvskl-element-desktop-1.12.7/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
desktopToDarwinBundle: Application bundles do not understand desktop entry field codes. Changed &#x27;element-desktop %u&#x27; to &#x27;element-desktop&#x27;.
desktopToDarwinBundle: using scalable icon scalable for size 16
desktopToDarwinBundle: using scalable icon scalable for size 16@2
desktopToDarwinBundle: using scalable icon scalable for size 32
desktopToDarwinBundle: using scalable icon scalable for size 32@2
desktopToDarwinBundle: using scalable icon scalable for size 128
desktopToDarwinBundle: using scalable icon scalable for size 128@2
desktopToDarwinBundle: using scalable icon scalable for size 256
desktopToDarwinBundle: using scalable icon scalable for size 256@2
desktopToDarwinBundle: using scalable icon scalable for size 512
desktopToDarwinBundle: using scalable icon scalable for size 512@2
Warning: no icons were found. Creating an empty icon for element.icns.
ln: failed to create symbolic link &#x27;/nix/store/dp9gjndc5mlmnr51fqryxspf1wjdvskl-element-desktop-1.12.7/Applications/Element.app/Contents/MacOS/Element&#x27;: File exists</pre>
