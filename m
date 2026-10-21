From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pear-desktop: bump electron to 44
Date: Wed, 21 Oct 2026 15:34:57 +0000
Message-ID: <576890.patch.dc9e617a7004@nixpkgs.nixlore.dev>
In-Reply-To: <576890@nixpkgs.nixlore.dev>
References: <576890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576890/commits/dc9e617a7004b96375ffc796d73bcb8166dd5d4a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pe/pear-desktop/electron-44.patch | 134 ++++++++++++++++++
 pkgs/by-name/pe/pear-desktop/package.nix      |  18 ++-
 2 files changed, 146 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/pe/pear-desktop/electron-44.patch

diff --git a/pkgs/by-name/pe/pear-desktop/electron-44.patch b/pkgs/by-name/pe/pear-desktop/electron-44.patch
new file mode 100644
index 000000000000..e3cb704192da
--- /dev/null
+++ b/pkgs/by-name/pe/pear-desktop/electron-44.patch
@@ -0,0 +1,134 @@
+diff --git a/package.json b/package.json
+index 70058383..0663a3a0 100644
+--- a/package.json
++++ b/package.json
+@@ -137,7 +137,7 @@
+     "cross-env": "10.1.0",
+     "del-cli": "7.0.0",
+     "discord-api-types": "0.38.49",
+-    "electron": "42.5.0",
++    "electron": "44.9.3",
+     "electron-builder": "26.15.3",
+     "electron-builder-squirrel-windows": "26.15.3",
+     "electron-devtools-installer": "4.0.0",
+diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
+index 056c50a2..4107feb0 100644
+--- a/pnpm-lock.yaml
++++ b/pnpm-lock.yaml
+@@ -32,7 +32,7 @@ importers:
+         version: 2.0.0(@types/node@26.0.0)
+       '@electron/remote':
+         specifier: 2.1.3
+-        version: 2.1.3(electron@42.5.0)
++        version: 2.1.3(electron@44.9.3)
+       '@ffmpeg.wasm/core-mt':
+         specifier: 0.12.0
+         version: 0.12.0
+@@ -47,10 +47,10 @@ importers:
+         version: 2.0.5
+       '@ghostery/adblocker-electron':
+         specifier: 2.18.0
+-        version: 2.18.0(electron@42.5.0)
++        version: 2.18.0(electron@44.9.3)
+       '@ghostery/adblocker-electron-preload':
+         specifier: 2.18.0
+-        version: 2.18.0(electron@42.5.0)
++        version: 2.18.0(electron@44.9.3)
+       '@hono/node-server':
+         specifier: 2.0.6
+         version: 2.0.6(hono@4.12.27)
+@@ -107,7 +107,7 @@ importers:
+         version: 15.1.0
+       custom-electron-prompt:
+         specifier: 1.6.1
+-        version: 1.6.1(electron@42.5.0)
++        version: 1.6.1(electron@44.9.3)
+       deepmerge-ts:
+         specifier: 7.1.5
+         version: 7.1.5
+@@ -281,8 +281,8 @@ importers:
+         specifier: 0.38.49
+         version: 0.38.49
+       electron:
+-        specifier: 42.5.0
+-        version: 42.5.0
++        specifier: 44.9.3
++        version: 44.9.3
+       electron-builder:
+         specifier: 26.15.3
+         version: 26.15.3(electron-builder-squirrel-windows@26.15.3)
+@@ -2240,8 +2240,8 @@ packages:
+     resolution: {integrity: sha512-bO3y10YikuUwUuDUQRM4KfwNkKhnpVO7IPdbsrejwN9/AABJzzTQ4GeHwyzNSrVO+tEH3/Np255a3sVZpZDjvg==}
+     engines: {node: '>=8.0.0'}
+ 
+-  electron@42.5.0:
+-    resolution: {integrity: sha512-cYEKS9XFz+c9fAB4jI0x49yz1FFzB55r3q96wu9YkwwJMv7t9202IE/ltlgy6yitl/J4M7C8JQcmUqdzDvPl/w==}
++  electron@44.9.3:
++    resolution: {integrity: sha512-Cv9/yMnZxNWsMlIe8T4v//NKHdUvbeyoTJoXE3BIcRxus2meeFaO9h/P3zB5d4cBXum51IgAYrT2QjpIDWKpJA==}
+     engines: {node: '>= 22.12.0'}
+     hasBin: true
+ 
+@@ -4374,9 +4374,9 @@ snapshots:
+     transitivePeerDependencies:
+       - supports-color
+ 
+-  '@electron/remote@2.1.3(electron@42.5.0)':
++  '@electron/remote@2.1.3(electron@44.9.3)':
+     dependencies:
+-      electron: 42.5.0
++      electron: 44.9.3
+ 
+   '@electron/universal@3.0.4':
+     dependencies:
+@@ -4564,16 +4564,16 @@ snapshots:
+     dependencies:
+       '@ghostery/adblocker-extended-selectors': 2.18.0
+ 
+-  '@ghostery/adblocker-electron-preload@2.18.0(electron@42.5.0)':
++  '@ghostery/adblocker-electron-preload@2.18.0(electron@44.9.3)':
+     dependencies:
+       '@ghostery/adblocker-content': 2.18.0
+-      electron: 42.5.0
++      electron: 44.9.3
+ 
+-  '@ghostery/adblocker-electron@2.18.0(electron@42.5.0)':
++  '@ghostery/adblocker-electron@2.18.0(electron@44.9.3)':
+     dependencies:
+       '@ghostery/adblocker': 2.18.0
+-      '@ghostery/adblocker-electron-preload': 2.18.0(electron@42.5.0)
+-      electron: 42.5.0
++      '@ghostery/adblocker-electron-preload': 2.18.0(electron@44.9.3)
++      electron: 44.9.3
+       tldts-experimental: 7.4.3
+ 
+   '@ghostery/adblocker-extended-selectors@2.18.0': {}
+@@ -5071,7 +5071,7 @@ snapshots:
+ 
+   '@types/electron-localshortcut@3.1.3':
+     dependencies:
+-      electron: 42.5.0
++      electron: 44.9.3
+     transitivePeerDependencies:
+       - supports-color
+ 
+@@ -5690,9 +5690,9 @@ snapshots:
+ 
+   csstype@3.2.3: {}
+ 
+-  custom-electron-prompt@1.6.1(electron@42.5.0):
++  custom-electron-prompt@1.6.1(electron@44.9.3):
+     optionalDependencies:
+-      electron: 42.5.0
++      electron: 44.9.3
+ 
+   data-uri-to-buffer@4.0.1: {}
+ 
+@@ -5950,7 +5950,7 @@ snapshots:
+     transitivePeerDependencies:
+       - supports-color
+ 
+-  electron@42.5.0:
++  electron@44.9.3:
+     dependencies:
+       '@electron-internal/extract-zip': 1.0.3
+       '@electron/get': 5.0.0
diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
index e011c3e4a230..cc90b85c1895 100644
--- a/pkgs/by-name/pe/pear-desktop/package.nix
+++ b/pkgs/by-name/pe/pear-desktop/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   actool,
-  electron_42,
+  electron_44,
   python3,
   copyDesktopItems,
   nodejs,
@@ -28,13 +28,19 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # MPRIS's DesktopEntry property needs to match the desktop entry basename
     ./fix-mpris-desktop-entry.patch
+    ./electron-44.patch
   ];
 
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      patches
+      ;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-y4eLjikf9X/682RdK0ZvW7+GR1Ei82UJ5SVop09B9wg=";
+    hash = "sha256-+pXfFHNPiczjNq+Dk8sQZBgTLsuHmWBaA8u8Tk2CXjU=";
   };
 
   nativeBuildInputs = [
@@ -52,13 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
   postBuild = ''
     pnpm build
 
-    cp -r ${electron_42.dist} electron-dist
+    cp -r ${electron_44.dist} electron-dist
     chmod -R u+w electron-dist
 
     ./node_modules/.bin/electron-builder \
       --dir \
       -c.electronDist=electron-dist \
-      -c.electronVersion=${electron_42.version}
+      -c.electronVersion=${electron_44.version}
   '';
 
   desktopItems = [
@@ -97,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    makeWrapper ${electron_42}/bin/electron $out/bin/pear-desktop \
+    makeWrapper ${electron_44}/bin/electron $out/bin/pear-desktop \
       --add-flags $out/share/pear-desktop/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
