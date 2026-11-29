From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devin-cli: drop ethancedwards8 as maintainer
Date: Sun, 29 Nov 2026 23:12:08 +0000
Message-ID: <595281.patch.d065f9957aad@nixpkgs.nixlore.dev>
In-Reply-To: <595281@nixpkgs.nixlore.dev>
References: <595281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595281/commits/d065f9957aadc2dc5f7d6fe8969132966c968c89
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/de/devin-cli/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/devin-cli/package.nix b/pkgs/by-name/de/devin-cli/package.nix
index 0f3cb2bef4f2..1a9a9a5feb5b 100644
--- a/pkgs/by-name/de/devin-cli/package.nix
+++ b/pkgs/by-name/de/devin-cli/package.nix
@@ -74,10 +74,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://devin.ai/cli";
     license = lib.licenses.unfree;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = with lib.maintainers; [
-      ethancedwards8
-      nhshah15
-    ];
+    maintainers = with lib.maintainers; [ nhshah15 ];
     mainProgram = "devin";
   };
 })
