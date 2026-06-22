From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.14.0 -> 8.15.0
Date: Mon, 22 Jun 2026 19:05:57 +0000
Message-ID: <534267.r4547322788@nixpkgs.nixlore.dev>
In-Reply-To: <534267@nixpkgs.nixlore.dev>
References: <534267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534267#pullrequestreview-4547322788
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
signal-desktop>   ⨯ Unsupported actool version. Must be on actool 26.0.0 or higher but found 1. Install Xcode 26 or higher to get a supported version of actool.  failedTask=build stackTrace=Error: Unsupported actool version. Must be on actool 26.0.0 or higher but found 1. Install Xcode 26 or higher to get a supported version of actool.
signal-desktop>     at checkActoolVersion (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/app-builder-lib@26.11.1_patch_hash=4b0b6a075db66810319028f6784bd5bb11cd9bb38570800f1fff_2e6b53adf15dc81aa7d73f883eab0e38/node_modules/app-builder-lib/src/util/macosIconComposer.ts:45:11)
signal-desktop>     at generateAssetCatalogForIcon (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/app-builder-lib@26.11.1_patch_hash=4b0b6a075db66810319028f6784bd5bb11cd9bb38570800f1fff_2e6b53adf15dc81aa7d73f883eab0e38/node_modules/app-builder-lib/src/util/macosIconComposer.ts:64:5)
signal-desktop>     at runner (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/app-builder-lib@26.11.1_patch_hash=4b0b6a075db66810319028f6784bd5bb11cd9bb38570800f1fff_2e6b53adf15dc81aa7d73f883eab0e38/node_modules/app-builder-lib/src/platformPackager.ts:803:28)
signal-desktop>     at MacPackager.applyCommonInfo (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/app-builder-lib@26.11.1_patch_hash=4b0b6a075db66810319028f6784bd5bb11cd9bb38570800f1fff_2e6b53adf15dc81aa7d73f883eab0e38/node_modules/app-builder-lib/src/macPackager.ts:557:26)
signal-desktop>     at createMacApp (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/app-builder-lib@26.11.1_patch_hash=4b0b6a075db66810319028f6784bd5bb11cd9bb38570800f1fff_2e6b53adf15dc81aa7d73f883eab0e38/node_modules/app-builder-lib/src/electron/electronMac.ts:118:3)
signal-desktop>     at beforeCopyExtraFiles (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/app-builder-lib@26.11.1_patch_hash=4b0b6a075db66810319028f6784bd5bb11cd9bb38570800f1fff_2e6b53adf15dc81aa7d73f883eab0e38/node_modules/app-builder-lib/src/electron/ElectronFramework.ts:65:5)
signal-desktop>     at MacPackager.doPack (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/app-builder-lib@26.11.1_patch_hash=4b0b6a075db66810319028f6784bd5bb11cd9bb38570800f1fff_2e6b53adf15dc81aa7d73f883eab0e38/node_modules/app-builder-lib/src/platformPackager.ts:321:7)
signal-desktop>     at MacPackager.pack (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/app-builder-lib@26.11.1_patch_hash=4b0b6a075db66810319028f6784bd5bb11cd9bb38570800f1fff_2e6b53adf15dc81aa7d73f883eab0e38/node_modules/app-builder-lib/src/macPackager.ts:252:9)
signal-desktop>     at Packager.doBuild (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/app-builder-lib@26.11.1_patch_hash=4b0b6a075db66810319028f6784bd5bb11cd9bb38570800f1fff_2e6b53adf15dc81aa7d73f883eab0e38/node_modules/app-builder-lib/src/packager.ts:551:11)
signal-desktop>     at executeFinally (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/builder-util@26.11.1/node_modules/builder-util/src/promise.ts:12:14)
signal-desktop>     at Packager.build (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/app-builder-lib@26.11.1_patch_hash=4b0b6a075db66810319028f6784bd5bb11cd9bb38570800f1fff_2e6b53adf15dc81aa7d73f883eab0e38/node_modules/app-builder-lib/src/packager.ts:471:31)
signal-desktop>     at executeFinally (/nix/var/nix/builds/0ddimkwpgya6i04s6kymx8208a/source/node_modules/.pnpm/builder-util@26.11.1/node_modules/builder-util/src/promise.ts:12:14)
```
