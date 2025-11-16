From: "RITISH DAS" <ritishdas116@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] removed a unnecessary comment
Date: Sun, 16 Nov 2025 17:38:50 +0000
Message-ID: <462308.patch.f6f453dc8580@nixpkgs.nixlore.dev>
In-Reply-To: <462308@nixpkgs.nixlore.dev>
References: <462308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462308/commits/f6f453dc8580d3d178bf1bee7999f3b3609f434c
X-GitHub-Login: ritishDas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/astm/package.nix b/pkgs/by-name/as/astm/package.nix
index 197c42663fb5..e9ef185e0914 100644
--- a/pkgs/by-name/as/astm/package.nix
+++ b/pkgs/by-name/as/astm/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Asset Manager (astm) is a asset manager to store components in your device kinda like a mini personal shadcn/ui.";
     homepage = "https://github.com/ritishDas/astm";
-    license = lib.licenses.mit; # or whatever applies
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ritishDas ];
     platforms = lib.platforms.linux;
   };
