From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonobus: comply with freedesktop icon specification
Date: Tue, 17 Feb 2026 22:43:15 +0000
Message-ID: <491535.patch.15789d049f94@nixpkgs.nixlore.dev>
In-Reply-To: <491535@nixpkgs.nixlore.dev>
References: <491535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491535/commits/15789d049f949deb4472a036420da56b404309b8
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonobus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sonobus/package.nix b/pkgs/by-name/so/sonobus/package.nix
index 89c44f0326da..7ad0b14b6e66 100644
--- a/pkgs/by-name/so/sonobus/package.nix
+++ b/pkgs/by-name/so/sonobus/package.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     cd ../linux
     ./install.sh "$out"
 
-    install -Dm444 $src/images/sonobus_logo_96.png $out/share/pixmaps/sonobus.png
+    install -Dm444 $src/images/sonobus_logo_96.png $out/share/icons/hicolor/96x96/apps/sonobus.png
 
     runHook postInstall
   '';
