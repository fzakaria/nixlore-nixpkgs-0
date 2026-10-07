From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-java: fix license
Date: Wed, 07 Oct 2026 08:57:56 +0000
Message-ID: <571223.patch.fb5bed3b1121@nixpkgs.nixlore.dev>
In-Reply-To: <571223@nixpkgs.nixlore.dev>
References: <571223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571223/commits/fb5bed3b1121497a209b0e7ca5020edcfc0a7913
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/co/coc-java/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coc-java/package.nix b/pkgs/by-name/co/coc-java/package.nix
index 48cc8ca2a813..f3a1a888d7e5 100644
--- a/pkgs/by-name/co/coc-java/package.nix
+++ b/pkgs/by-name/co/coc-java/package.nix
@@ -23,7 +23,7 @@ buildNpmPackage (finalAttrs: {
   meta = {
     description = "Java extension for coc.nvim";
     homepage = "https://github.com/neoclide/coc-java";
-    license = lib.licenses.mit;
+    license = lib.licenses.epl10;
     maintainers = [ ];
   };
 })
