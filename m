From: "hamed elfayome" <hamedelfayome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Correct platforms array syntax in package.nix
Date: Tue, 21 Apr 2026 19:59:20 +0000
Message-ID: <512176.patch.78705ba7a4fc@nixpkgs.nixlore.dev>
In-Reply-To: <512176@nixpkgs.nixlore.dev>
References: <512176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512176/commits/78705ba7a4fc1db5e35d0a9ae4633bcfc7a27b0f
X-GitHub-Login: hamed-elfayome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix formatting issue in platforms array.
---
 pkgs/by-name/cl/claude-usage-tracker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-usage-tracker/package.nix b/pkgs/by-name/cl/claude-usage-tracker/package.nix
index 1e9ff05ea332..71e62e158de1 100644
--- a/pkgs/by-name/cl/claude-usage-tracker/package.nix
+++ b/pkgs/by-name/cl/claude-usage-tracker/package.nix
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/hamed-elfayome/Claude-Usage-Tracker";
     changelog = "https://github.com/hamed-elfayome/Claude-Usage-Tracker/releases/tag/v${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "aarch64-darwin", "x86_64-darwin" ];
+    platforms = [ "aarch64-darwin" "x86_64-darwin" ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ myzel394 ];
   };
