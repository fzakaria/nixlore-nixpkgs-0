From: "e1618033" <dev@ronapa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] internxt-drive: fix formatting in package.nix
Date: Sat, 18 Apr 2026 22:17:08 +0000
Message-ID: <511247.patch.55e013c8defa@nixpkgs.nixlore.dev>
In-Reply-To: <511247@nixpkgs.nixlore.dev>
References: <511247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511247/commits/55e013c8defa595ff4edb088843e5a16015b9983
X-GitHub-Login: e1618033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/internxt-drive/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/internxt-drive/package.nix b/pkgs/by-name/in/internxt-drive/package.nix
index cc36966e37bd..157b58c691db 100644
--- a/pkgs/by-name/in/internxt-drive/package.nix
+++ b/pkgs/by-name/in/internxt-drive/package.nix
@@ -18,7 +18,7 @@
   meta = with lib; {
     description = "Internxt Drive desktop client for encrypted cloud storage";
     homepage = "https://internxt.com";
-    license = licenses.agpl3Only; # aggiorna dopo il curl
+    license = licenses.agpl3Only;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ e1618033 ];
     sourceProvenance = [ sourceTypes.binaryNativeCode ];
