From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stoat-desktop: 1.4.2 -> 1.5.3
Date: Mon, 07 Sep 2026 21:09:36 +0000
Message-ID: <554689.c5575656633@nixpkgs.nixlore.dev>
In-Reply-To: <554689@nixpkgs.nixlore.dev>
References: <554689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554689#issuecomment-5575656633
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554689`
Commit: `91e868295ced4d5ed133efde228f65868cc55e7c`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stoat-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stoat-desktop

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- stoat-desktop

---

stoat-desktop
<pre>✔ Building main and preload targets...
✔ [plugin-vite] Building production Vite bundles
✔ Running prePackage hook
✔ Running packaging hooks
❯ Packaging application
› Determining targets...
❯ Packaging for arm64 on darwin
❯ Copying files
❯ Preparing native dependencies
❯ Finalizing package
✔ Copying files

An unhandled rejection has occurred inside Forge:
TypeError: Cannot read properties of undefined (reading &#x27;toString&#x27;)
at flipFuses (/nix/var/nix/builds/nix-88418-25152814/source/node_modules/@electron/fuses/dist/index.js:148:41)
    at async /nix/var/nix/builds/nix-88418-25152814/source/node_modules/@electron-forge/plugin-fuses/dist/FusesPlugin.js:35:21
    at async PluginInterface.triggerHook (/nix/var/nix/builds/nix-88418-25152814/source/node_modules/@electron-forge/core/dist/util/plugin-interface.js:69:25)
    at async runHook (/nix/var/nix/builds/nix-88418-25152814/source/node_modules/@electron-forge/core/dist/util/hook.js:20:5)
    at async /nix/var/nix/builds/nix-88418-25152814/source/node_modules/@electron-forge/core/dist/api/package.js:173:25
[ELIFECYCLE] Command failed with exit code 1.</pre>
