From: "hamed elfayome" <hamedelfayome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claude-usage-tracker: 3.0.3 -> 3.1.1
Date: Tue, 21 Apr 2026 19:59:19 +0000
Message-ID: <512176.patch.22d89c178f09@nixpkgs.nixlore.dev>
In-Reply-To: <512176@nixpkgs.nixlore.dev>
References: <512176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512176/commits/22d89c178f09150d9638df063a9d6f8c9a8ebc06
X-GitHub-Login: hamed-elfayome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-usage-tracker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-usage-tracker/package.nix b/pkgs/by-name/cl/claude-usage-tracker/package.nix
index 2b93aa10a29d..1e9ff05ea332 100644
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
 
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/hamed-elfayome/Claude-Usage-Tracker";
     changelog = "https://github.com/hamed-elfayome/Claude-Usage-Tracker/releases/tag/v${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = [ "aarch64-darwin", "x86_64-darwin" ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ myzel394 ];
   };
