From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeronoi: add riscv64-linux support
Date: Wed, 14 Oct 2026 06:06:39 +0000
Message-ID: <573905.patch.c3fb2c2b5bdc@nixpkgs.nixlore.dev>
In-Reply-To: <573905@nixpkgs.nixlore.dev>
References: <573905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573905/commits/c3fb2c2b5bdc0ce360adbc1efa023341aac5e4df
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valeronoi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/valeronoi/package.nix b/pkgs/by-name/va/valeronoi/package.nix
index 1e6295b08e30..d1cd1ff7c7cc 100644
--- a/pkgs/by-name/va/valeronoi/package.nix
+++ b/pkgs/by-name/va/valeronoi/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/ccoors/Valeronoi/";
     description = "WiFi mapping companion app for Valetudo";
     license = lib.licenses.gpl3Only;
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       nova-madeline
       maeve
