From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [Backport release-26.05] opencode{,-desktop}: 1.15.10 -> 1.19.3
Date: Tue, 17 Nov 2026 14:49:57 +0000
Message-ID: <584289.c6951485625@nixpkgs.nixlore.dev>
In-Reply-To: <584289@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289#issuecomment-6951485625
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584289`
Commit: `95d974531effaf4a32f9bbc6f74da643037bc50a`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- opencode-desktop

  ✅ 2 packages built:

- models-dev
- opencode

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- opencode-desktop

  ✅ 2 packages built:

- models-dev
- opencode

---
### `x86_64-darwin`

  ⏩ 1 package marked as broken and skipped:

- opencode-desktop

  ❌ 2 packages failed to build:

- models-dev
- opencode

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- opencode-desktop

  ✅ 2 packages built:

- models-dev
- opencode

---

models-dev
<pre>copying path &#x27;/nix/store/7c8z59gnclds50qpy0gmpn25ncgc1fp9-ICU-76142.3.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/lkrfiycjiwyk4bj2kxfrmavi48nd56bs-models-dev-node_modules-0-unstable-2026-05-19&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8cx7dy03g3l1mi1fwsm6j153lspiyiiz-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/cg7sv4ck19155k61a3lfl4rshifssxni-generate-schema.ts&#x27; from &#x27;https://nix-community.cachix.org&#x27;...
copying path &#x27;/nix/store/3sjjbg3nlh50dnnhnns7bh74a2i3xqg3-bun-1.3.13&#x27; from &#x27;https://cache.nixos.org&#x27;...
dyld[15219]: Library not loaded: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: &lt;92001723-6815-341C-9D8C-365FB7A9D56F&gt; /nix/store/p1y9nknrnd66dgbw0jw9dgajipr4lffh-bash-5.3p9/bin/bash
  Reason: tried: &#x27;/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation&#x27; (no such file, no dyld cache)</pre>
