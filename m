From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] whoogle-search: remove malte-v from maintainers
Date: Wed, 17 Dec 2025 14:33:39 +0000
Message-ID: <471685.patch.b82b604aa807@nixpkgs.nixlore.dev>
In-Reply-To: <471685@nixpkgs.nixlore.dev>
References: <471685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471685/commits/b82b604aa80733c99ab2a118473aa16a1379dc66
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whoogle-search/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/wh/whoogle-search/package.nix b/pkgs/by-name/wh/whoogle-search/package.nix
index 0ea0c83d1c20..0129eb45ee94 100644
--- a/pkgs/by-name/wh/whoogle-search/package.nix
+++ b/pkgs/by-name/wh/whoogle-search/package.nix
@@ -73,10 +73,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/benbusby/whoogle-search";
     description = "Self-hosted, ad-free, privacy-respecting metasearch engine";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      malte-v
-      SchweGELBin
-    ];
+    maintainers = [ lib.maintainers.SchweGELBin ];
     mainProgram = "whoogle-search";
   };
 })
