From: "ssoss" <skyler.soss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jimtcl: add meta.mainProgram attribute
Date: Thu, 25 Sep 2025 10:23:50 +0000
Message-ID: <445999.patch.531cfb1214df@nixpkgs.nixlore.dev>
In-Reply-To: <445999@nixpkgs.nixlore.dev>
References: <445999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445999/commits/531cfb1214df5028fff0d0854a4a5c79f0f23bee
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jimtcl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ji/jimtcl/package.nix b/pkgs/by-name/ji/jimtcl/package.nix
index 53e749cdfdf8..73e0d6e568a6 100644
--- a/pkgs/by-name/ji/jimtcl/package.nix
+++ b/pkgs/by-name/ji/jimtcl/package.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://jim.tcl.tk/";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
+    mainProgram = "jimsh";
     maintainers = with lib.maintainers; [
       dbohdan
       fgaz
