From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] whoogle-search: add SchweGELBin as maintainer
Date: Wed, 17 Dec 2025 14:33:38 +0000
Message-ID: <471685.patch.8ac841d59bc8@nixpkgs.nixlore.dev>
In-Reply-To: <471685@nixpkgs.nixlore.dev>
References: <471685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471685/commits/8ac841d59bc8ff5c5d2e6b475e2475ab34c4f16d
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whoogle-search/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whoogle-search/package.nix b/pkgs/by-name/wh/whoogle-search/package.nix
index 45ce6d19821e..0ea0c83d1c20 100644
--- a/pkgs/by-name/wh/whoogle-search/package.nix
+++ b/pkgs/by-name/wh/whoogle-search/package.nix
@@ -73,7 +73,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/benbusby/whoogle-search";
     description = "Self-hosted, ad-free, privacy-respecting metasearch engine";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ malte-v ];
+    maintainers = with lib.maintainers; [
+      malte-v
+      SchweGELBin
+    ];
     mainProgram = "whoogle-search";
   };
 })
