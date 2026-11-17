From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pear-desktop: 3.12.0 -> 3.12.1
Date: Tue, 17 Nov 2026 15:08:14 +0000
Message-ID: <589552.patch.e39c7d963a29@nixpkgs.nixlore.dev>
In-Reply-To: <589552@nixpkgs.nixlore.dev>
References: <589552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589552/commits/e39c7d963a29d7a69e736496c3214848ee75e966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pear-devs/pear-desktop/blob/master/changelog.md#v3121
---
 .../by-name/pe/pear-desktop/electron-44.patch | 134 ------------------
 pkgs/by-name/pe/pear-desktop/package.nix      |  23 ++-
 2 files changed, 11 insertions(+), 146 deletions(-)
 delete mode 100644 pkgs/by-name/pe/pear-desktop/electron-44.patch

diff --git a/pkgs/by-name/pe/pear-desktop/electron-44.patch b/pkgs/by-name/pe/pear-desktop/electron-44.patch
deleted file mode 100644
index e3cb704192da..000000000000
--- a/pkgs/by-name/pe/pear-desktop/electron-44.patch
+++ /dev/null
@@ -1,134 +0,0 @@
-diff --git a/package.json b/package.json
-index 70058383..0663a3a0 100644
---- a/package.json
-+++ b/package.json
-@@ -137,7 +137,7 @@
-     "cross-env": "10.1.0",
-     "del-cli": "7.0.0",
-     "discord-api-types": "0.38.49",
--    "electron": "42.5.0",
-+    "electron": "44.9.3",
-     "electron-builder": "26.15.3",
-     "electron-builder-squirrel-windows": "26.15.3",
-     "electron-devtools-installer": "4.0.0",
-diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
-index 056c50a2..4107feb0 100644
---- a/pnpm-lock.yaml
-+++ b/pnpm-lock.yaml
-@@ -32,7 +32,7 @@ importers:
-         version: 2.0.0(@types/node@26.0.0)
-       '@electron/remote':
-         specifier: 2.1.3
--        version: 2.1.3(electron@42.5.0)
-+        version: 2.1.3(electron@44.9.3)
-       '@ffmpeg.wasm/core-mt':
-         specifier: 0.12.0
-         version: 0.12.0
-@@ -47,10 +47,10 @@ importers:
-         version: 2.0.5
-       '@ghostery/adblocker-electron':
-         specifier: 2.18.0
--        version: 2.18.0(electron@42.5.0)
-+        version: 2.18.0(electron@44.9.3)
-       '@ghostery/adblocker-electron-preload':
-         specifier: 2.18.0
--        version: 2.18.0(electron@42.5.0)
-+        version: 2.18.0(electron@44.9.3)
-       '@hono/node-server':
-         specifier: 2.0.6
-         version: 2.0.6(hono@4.12.27)
-@@ -107,7 +107,7 @@ importers:
-         version: 15.1.0
-       custom-electron-prompt:
-         specifier: 1.6.1
--        version: 1.6.1(electron@42.5.0)
-+        version: 1.6.1(electron@44.9.3)
-       deepmerge-ts:
-         specifier: 7.1.5
-         version: 7.1.5
-@@ -281,8 +281,8 @@ importers:
-         specifier: 0.38.49
-         version: 0.38.49
-       electron:
--        specifier: 42.5.0
--        version: 42.5.0
-+        specifier: 44.9.3
-+        version: 44.9.3
-       electron-builder:
-         specifier: 26.15.3
-         version: 26.15.3(electron-builder-squirrel-windows@26.15.3)
-@@ -2240,8 +2240,8 @@ packages:
-     resolution: {integrity: sha512-bO3y10YikuUwUuDUQRM4KfwNkKhnpVO7IPdbsrejwN9/AABJzzTQ4GeHwyzNSrVO+tEH3/Np255a3sVZpZDjvg==}
-     engines: {node: '>=8.0.0'}
- 
--  electron@42.5.0:
--    resolution: {integrity: sha512-cYEKS9XFz+c9fAB4jI0x49yz1FFzB55r3q96wu9YkwwJMv7t9202IE/ltlgy6yitl/J4M7C8JQcmUqdzDvPl/w==}
-+  electron@44.9.3:
-+    resolution: {integrity: sha512-Cv9/yMnZxNWsMlIe8T4v//NKHdUvbeyoTJoXE3BIcRxus2meeFaO9h/P3zB5d4cBXum51IgAYrT2QjpIDWKpJA==}
-     engines: {node: '>= 22.12.0'}
-     hasBin: true
- 
-@@ -4374,9 +4374,9 @@ snapshots:
-     transitivePeerDependencies:
-       - supports-color
- 
--  '@electron/remote@2.1.3(electron@42.5.0)':
-+  '@electron/remote@2.1.3(electron@44.9.3)':
-     dependencies:
--      electron: 42.5.0
-+      electron: 44.9.3
- 
-   '@electron/universal@3.0.4':
-     dependencies:
-@@ -4564,16 +4564,16 @@ snapshots:
-     dependencies:
-       '@ghostery/adblocker-extended-selectors': 2.18.0
- 
--  '@ghostery/adblocker-electron-preload@2.18.0(electron@42.5.0)':
-+  '@ghostery/adblocker-electron-preload@2.18.0(electron@44.9.3)':
-     dependencies:
-       '@ghostery/adblocker-content': 2.18.0
--      electron: 42.5.0
-+      electron: 44.9.3
- 
--  '@ghostery/adblocker-electron@2.18.0(electron@42.5.0)':
-+  '@ghostery/adblocker-electron@2.18.0(electron@44.9.3)':
-     dependencies:
-       '@ghostery/adblocker': 2.18.0
--      '@ghostery/adblocker-electron-preload': 2.18.0(electron@42.5.0)
--      electron: 42.5.0
-+      '@ghostery/adblocker-electron-preload': 2.18.0(electron@44.9.3)
-+      electron: 44.9.3
-       tldts-experimental: 7.4.3
- 
-   '@ghostery/adblocker-extended-selectors@2.18.0': {}
-@@ -5071,7 +5071,7 @@ snapshots:
- 
-   '@types/electron-localshortcut@3.1.3':
-     dependencies:
--      electron: 42.5.0
-+      electron: 44.9.3
-     transitivePeerDependencies:
-       - supports-color
- 
-@@ -5690,9 +5690,9 @@ snapshots:
- 
-   csstype@3.2.3: {}
- 
--  custom-electron-prompt@1.6.1(electron@42.5.0):
-+  custom-electron-prompt@1.6.1(electron@44.9.3):
-     optionalDependencies:
--      electron: 42.5.0
-+      electron: 44.9.3
- 
-   data-uri-to-buffer@4.0.1: {}
- 
-@@ -5950,7 +5950,7 @@ snapshots:
-     transitivePeerDependencies:
-       - supports-color
- 
--  electron@42.5.0:
-+  electron@44.9.3:
-     dependencies:
-       '@electron-internal/extract-zip': 1.0.3
-       '@electron/get': 5.0.0
diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
index cc90b85c1895..f47aeba874e5 100644
--- a/pkgs/by-name/pe/pear-desktop/package.nix
+++ b/pkgs/by-name/pe/pear-desktop/package.nix
@@ -4,11 +4,11 @@
   fetchFromGitHub,
   makeWrapper,
   actool,
-  electron_44,
+  electron_45,
   python3,
   copyDesktopItems,
   nodejs,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   makeDesktopItem,
@@ -16,19 +16,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "pear-desktop";
-  version = "3.12.0";
+  version = "3.12.1";
 
   src = fetchFromGitHub {
     owner = "pear-devs";
     repo = "pear-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RSQPwsED3YK5VScVAXH3f8Lz74v1b2448gro1Vo22hg=";
+    hash = "sha256-Xea/MC/UgmCZfljRKe7MTER6uHdXYEAD7FNUT0OEoHU=";
   };
 
   patches = [
     # MPRIS's DesktopEntry property needs to match the desktop entry basename
     ./fix-mpris-desktop-entry.patch
-    ./electron-44.patch
   ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -38,9 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
       src
       patches
       ;
-    pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = "sha256-+pXfFHNPiczjNq+Dk8sQZBgTLsuHmWBaA8u8Tk2CXjU=";
+    pnpm = pnpm_12;
+    fetcherVersion = 5;
+    hash = "sha256-UbwYXliu7RFJhlo3tHbxFv4Co6MsM44Ha6ynkd0U4Lw=";
   };
 
   nativeBuildInputs = [
@@ -48,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_12
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ actool ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ copyDesktopItems ];
@@ -58,13 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
   postBuild = ''
     pnpm build
 
-    cp -r ${electron_44.dist} electron-dist
+    cp -r ${electron_45.dist} electron-dist
     chmod -R u+w electron-dist
 
     ./node_modules/.bin/electron-builder \
       --dir \
       -c.electronDist=electron-dist \
-      -c.electronVersion=${electron_44.version}
+      -c.electronVersion=${electron_45.version}
   '';
 
   desktopItems = [
@@ -103,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    makeWrapper ${electron_44}/bin/electron $out/bin/pear-desktop \
+    makeWrapper ${electron_45}/bin/electron $out/bin/pear-desktop \
       --add-flags $out/share/pear-desktop/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
