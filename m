From: "Cameron Brown" <me@cbrxyz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pdf-parser.meta.maintainers: add cbrxyz
Date: Sun, 17 May 2026 15:41:42 +0000
Message-ID: <521280.patch.8a12649364ed@nixpkgs.nixlore.dev>
In-Reply-To: <521280@nixpkgs.nixlore.dev>
References: <521280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521280/commits/8a12649364ed2cb78028951955cb6c80886449f8
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdf-parser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdf-parser/package.nix b/pkgs/by-name/pd/pdf-parser/package.nix
index cbaef6437fbc..80eb819c4227 100644
--- a/pkgs/by-name/pd/pdf-parser/package.nix
+++ b/pkgs/by-name/pd/pdf-parser/package.nix
@@ -54,7 +54,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
     homepage = "https://blog.didierstevens.com/programs/pdf-tools/";
     license = lib.licenses.publicDomain;
-    maintainers = [ lib.maintainers.lightdiscord ];
+    maintainers = with lib.maintainers; [ cbrxyz ];
     platforms = lib.platforms.all;
     mainProgram = "pdf-parser.py";
   };
