From: "dimunyx" <botnarudumitru10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue: updated package.nix
Date: Mon, 10 Aug 2026 12:34:01 +0000
Message-ID: <551125.patch.2bb2f0b3db36@nixpkgs.nixlore.dev>
In-Reply-To: <551125@nixpkgs.nixlore.dev>
References: <551125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551125/commits/2bb2f0b3db36ab487b22854d1fb6986ad2e8378a
X-GitHub-Login: dimunyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 41 +++++++++----------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix b/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix
index d642d7904106..8f9e4962c048 100644
--- a/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix
+++ b/pkgs/by-name/bi/bibata-modern-catppuccin-mocha-blue/package.nix
@@ -1,29 +1,28 @@
 {
-    lib,
-    stdenvNoCC,
-    fetchurl,
+  lib,
+  stdenvNoCC,
+  fetchurl,
 }:
 
 stdenvNoCC.mkDerivation {
-    pname = "bibata-modern-catppuccin-mocha-blue";
-    version = "unstable-2026-08-10";
+  pname = "bibata-modern-catppuccin-mocha-blue";
+  version = "unstable-2026-08-10";
 
-    src = fetchurl {
-      url =
-      "https://github.com/dimunyx/Bibata-Modern-Catppuccin-Mocha-Blue/raw/refs/heads/main/pkgs/Bibata-Modern-Catppuccin-Mocha-Blue.tar.xz";
-      hash = "sha256-gNdBFXAaaeRKIgYM8Nwl8X+Wupa3CLHeJ49A35/Ams8=";
-    };
+  src = fetchurl {
+    url = "https://github.com/dimunyx/Bibata-Modern-Catppuccin-Mocha-Blue/raw/refs/heads/main/pkgs/Bibata-Modern-Catppuccin-Mocha-Blue.tar.xz";
+    hash = "sha256-gNdBFXAaaeRKIgYM8Nwl8X+Wupa3CLHeJ49A35/Ams8=";
+  };
 
-    installPhase = ''
-      install -dm 0755 "$out/share/icons"
-      tar -xJf "$src" -C "$out/share/icons"
-    '';
+  installPhase = ''
+    install -dm 0755 "$out/share/icons"
+    tar -xJf "$src" -C "$out/share/icons"
+  '';
 
-    meta = {
-      description = "Bibata Modern Catppuccin Mocha Blue cursor theme";
-      homepage = "https://github.com/dimunyx/Bibata-Modern-Catppuccin-Mocha-Blue";
-      license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.linux;
-      maintainers = [ ];
-    };
+  meta = {
+    description = "Bibata Modern Catppuccin Mocha Blue cursor theme";
+    homepage = "https://github.com/dimunyx/Bibata-Modern-Catppuccin-Mocha-Blue";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
 }
