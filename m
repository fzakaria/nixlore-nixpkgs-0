From: "workflow" <w0rkflow@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antlr3_5: remove workflow from maintainers
Date: Thu, 26 Nov 2026 19:00:50 +0000
Message-ID: <593770.patch.ce9e445720c0@nixpkgs.nixlore.dev>
In-Reply-To: <593770@nixpkgs.nixlore.dev>
References: <593770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593770/commits/ce9e445720c0a666b203df1091b2a0582b38037b
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code 2.1.322:claude-opus-5-5
Signed-off-by: workflow <w0rkflow@pm.me>
---
 pkgs/by-name/an/antlr3_5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antlr3_5/package.nix b/pkgs/by-name/an/antlr3_5/package.nix
index 390c03f9c32b..0690625f87f1 100644
--- a/pkgs/by-name/an/antlr3_5/package.nix
+++ b/pkgs/by-name/an/antlr3_5/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = [ lib.maintainers.workflow ];
+    maintainers = [ ];
   };
 }
