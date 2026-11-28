From: "Andre (Kay)" <kaayzouee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antlr3_5: add kaayzouee as maintainer
Date: Sat, 28 Nov 2026 20:17:50 +0000
Message-ID: <594696.patch.a77dd59e1479@nixpkgs.nixlore.dev>
In-Reply-To: <594696@nixpkgs.nixlore.dev>
References: <594696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594696/commits/a77dd59e1479585549bf4767d6e6975fbcb4edcc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9ce84ebd85a1a2af162349a349e1926a40ea1e5d)
---
 pkgs/development/tools/parsing/antlr/3.5.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/antlr/3.5.nix b/pkgs/development/tools/parsing/antlr/3.5.nix
index 390c03f9c32b..678910f093ab 100644
--- a/pkgs/development/tools/parsing/antlr/3.5.nix
+++ b/pkgs/development/tools/parsing/antlr/3.5.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = [ lib.maintainers.workflow ];
+    maintainers = [ lib.maintainers.kaayzouee ];
   };
 }
