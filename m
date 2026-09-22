From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-enter: fix homepage link
Date: Tue, 22 Sep 2026 12:37:24 +0000
Message-ID: <565830.patch.03502a97ab07@nixpkgs.nixlore.dev>
In-Reply-To: <565830@nixpkgs.nixlore.dev>
References: <565830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565830/commits/03502a97ab073a3f7a815ac54681e40be0ff8dc3
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-enter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-enter/package.nix b/pkgs/by-name/ni/nixos-enter/package.nix
index 4839b3a34053..16c374e8a3b3 100644
--- a/pkgs/by-name/ni/nixos-enter/package.nix
+++ b/pkgs/by-name/ni/nixos-enter/package.nix
@@ -28,7 +28,7 @@ replaceVarsWith {
 
   meta = {
     description = "Run a command in a NixOS chroot environment";
-    homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nixos-install";
+    homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nixos-enter";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     mainProgram = "nixos-enter";
