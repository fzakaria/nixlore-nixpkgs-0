From: "Andre (Kay)" <kaayzouee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antlr3_5: add kaayzouee as maintainer
Date: Sat, 28 Nov 2026 20:17:58 +0000
Message-ID: <594697.patch.f34136e68e3c@nixpkgs.nixlore.dev>
In-Reply-To: <594697@nixpkgs.nixlore.dev>
References: <594697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594697/commits/f34136e68e3cf755ef7b042c2d34854ad841adc2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9ce84ebd85a1a2af162349a349e1926a40ea1e5d)
---
 pkgs/by-name/an/antlr3_5/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antlr3_5/package.nix b/pkgs/by-name/an/antlr3_5/package.nix
index 390c03f9c32b..678910f093ab 100644
--- a/pkgs/by-name/an/antlr3_5/package.nix
+++ b/pkgs/by-name/an/antlr3_5/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = [ lib.maintainers.workflow ];
+    maintainers = [ lib.maintainers.kaayzouee ];
   };
 }
