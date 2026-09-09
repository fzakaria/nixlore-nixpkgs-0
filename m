From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_sable{,-unwrapped}_1.20.0_=E2=86=92_1.21.0?=
Date: Wed, 09 Sep 2026 08:53:49 +0000
Message-ID: <561536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561536
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

Sable

### Upstream version

1.21.0

### Nixpkgs version

1.20.0

### Changelog

https://github.com/SableClient/Sable/releases/tag/v1.21.0

### Additional context

I did try to upgrade it myself, but I got some errors, both with the nix shell of Sable itself, and updating the version in nixpkgs:
```
[...]
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

> sable@1.21.0 build /build/source
> vite build

vite v7.3.5 building client environment for production...
✓ 5531 modules transformed.
✗ Build failed in 3.76s
error during build:
[vite-plugin-pwa:build] [plugin vite-plugin-pwa:build] There was an error during the build:
  Failed to resolve entry for package "@sableclient/matrixrtc". The package may have incorrect main/module/exports specified in its package.json.
Additionally, handling the error in the 'buildEnd' hook caused the following error:
  Failed to resolve entry for package "@sableclient/matrixrtc". The package may have incorrect main/module/exports specified in its package.json.
    at getRollupError (file:///build/source/node_modules/.pnpm/rollup@4.62.0/node_modules/rollup/dist/es/shared/parseAst.js:317:41)
    at file:///build/source/node_modules/.pnpm/rollup@4.62.0/node_modules/rollup/dist/es/shared/node-entry.js:23898:39
    at async catchUnfinishedHookActions (file:///build/source/node_modules/.pnpm/rollup@4.62.0/node_modules/rollup/dist/es/shared/node-entry.js:23356:16)
    at async rollupInternal (file:///build/source/node_modules/.pnpm/rollup@4.62.0/node_modules/rollup/dist/es/shared/node-entry.js:23881:5)
    at async buildEnvironment (file:///build/source/node_modules/.pnpm/vite@7.3.5_@types+node@24.13.2_jiti@2.7.0_lightningcss@1.33.0_terser@5.50.0_yaml@2.9.0/node_modules/vite/dist/node/chunks/config.js:33621:12)
    at async Object.build (file:///build/source/node_modules/.pnpm/vite@7.3.5_@types+node@24.13.2_jiti@2.7.0_lightningcss@1.33.0_terser@5.50.0_yaml@2.9.0/node_modules/vite/dist/node/chunks/config.js:33980:19)
    at async Object.buildApp (file:///build/source/node_modules/.pnpm/@cloudflare+vite-plugin@1.51.1_vite@7.3.5_@types+node@24.13.2_jiti@2.7.0_lightningcss@1_48ad2238e0236283a85e6adb5c93737d/node_modules/@cloudflare/vite-plugin/dist/index.mjs:68884:24)
    at async Object.buildApp (file:///build/source/node_modules/.pnpm/vite@7.3.5_@types+node@24.13.2_jiti@2.7.0_lightningcss@1.33.0_terser@5.50.0_yaml@2.9.0/node_modules/vite/dist/node/chunks/config.js:33972:6)
    at async CAC.<anonymous> (file:///build/source/node_modules/.pnpm/vite@7.3.5_@types+node@24.13.2_jiti@2.7.0_lightningcss@1.33.0_terser@5.50.0_yaml@2.9.0/node_modules/vite/dist/node/cli.js:629:3)
 ELIFECYCLE  Command failed with exit code 1.
```
### Notify maintainers

@fugidev

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561536
