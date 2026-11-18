From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ejs: adopt
Date: Wed, 18 Nov 2026 21:28:58 +0000
Message-ID: <590080.patch.246c5dc436d2@nixpkgs.nixlore.dev>
In-Reply-To: <590080@nixpkgs.nixlore.dev>
References: <590080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590080/commits/246c5dc436d208bac13bea53cb96163d89ee8030
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ej/ejs/package.nix b/pkgs/by-name/ej/ejs/package.nix
index 50e4bd43ee9b..daf0b516cf59 100644
--- a/pkgs/by-name/ej/ejs/package.nix
+++ b/pkgs/by-name/ej/ejs/package.nix
@@ -34,6 +34,6 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://ejs.co";
     license = lib.licenses.asl20;
     mainProgram = "ejs";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.samirbgno ];
   };
 })
