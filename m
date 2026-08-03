From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cronet-go: add moraxyc as maintainer
Date: Mon, 03 Aug 2026 11:44:48 +0000
Message-ID: <548792.patch.b93af6efdb1c@nixpkgs.nixlore.dev>
In-Reply-To: <548792@nixpkgs.nixlore.dev>
References: <548792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548792/commits/b93af6efdb1ceae11e35e9df30a39516ecc93cfa
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cronet-go/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
index ffdbf1e7b9eb..099206a3f26b 100644
--- a/pkgs/by-name/cr/cronet-go/package.nix
+++ b/pkgs/by-name/cr/cronet-go/package.nix
@@ -95,7 +95,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Go bindings for naiveproxy";
     homepage = "https://github.com/SagerNet/cronet-go";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ prince213 ];
+    maintainers = with lib.maintainers; [
+      prince213
+      moraxyc
+    ];
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
   };
 })
