From: "hamed elfayome" <hamedelfayome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-usage-tracker: 3.0.3 -> 3.1.1
Date: Tue, 21 Apr 2026 20:11:41 +0000
Message-ID: <512179.patch.c20dbfdcec8a@nixpkgs.nixlore.dev>
In-Reply-To: <512179@nixpkgs.nixlore.dev>
References: <512179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512179/commits/c20dbfdcec8ab6abd49a650f25acf4c1bb0d198a
X-GitHub-Login: hamed-elfayome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-usage-tracker/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-usage-tracker/package.nix b/pkgs/by-name/cl/claude-usage-tracker/package.nix
index 2b93aa10a29d..0ff5572279b7 100644
--- a/pkgs/by-name/cl/claude-usage-tracker/package.nix
+++ b/pkgs/by-name/cl/claude-usage-tracker/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "claude-usage-tracker";
-  version = "3.0.3";
+  version = "3.1.1";
 
   src = fetchzip {
     url = "https://github.com/hamed-elfayome/Claude-Usage-Tracker/releases/download/v${finalAttrs.version}/Claude-Usage.zip";
-    hash = "sha256-Yc4SukriyiLI/8U+rdhc3Jh/mD2V/0EF57rsVV0J3s4=";
+    hash = "";
     stripRoot = false;
   };
 
@@ -34,7 +34,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/hamed-elfayome/Claude-Usage-Tracker";
     changelog = "https://github.com/hamed-elfayome/Claude-Usage-Tracker/releases/tag/v${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = [ 
+      "aarch64-darwin"
+      "x86_64-darwin" 
+    ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ myzel394 ];
   };
