From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightburn: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 11:49:56 +0000
Message-ID: <492733.patch.25c6eae1fbc6@nixpkgs.nixlore.dev>
In-Reply-To: <492733@nixpkgs.nixlore.dev>
References: <492733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492733/commits/25c6eae1fbc685495b4e55417b8afde341b56357
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightburn/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lightburn/package.nix b/pkgs/by-name/li/lightburn/package.nix
index 1b4e5bd9de1e..efb78c8c2655 100644
--- a/pkgs/by-name/li/lightburn/package.nix
+++ b/pkgs/by-name/li/lightburn/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/opt
     cp -ar LightBurn $out/opt/lightburn
-    install -Dm644 $out/opt/lightburn/LightBurn.png $out/share/pixmaps/lightburn.png
+    install -Dm644 $out/opt/lightburn/LightBurn.png $out/share/icons/hicolor/512x512/apps/lightburn.png
 
     runHook postInstall
   '';
