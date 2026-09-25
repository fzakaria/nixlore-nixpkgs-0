From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] isso: fix homepage
Date: Fri, 25 Sep 2026 22:33:57 +0000
Message-ID: <566990.patch.a745123455a7@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/a745123455a7d8ca71e3b792aded414450ccf6ee
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isso/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isso/package.nix b/pkgs/by-name/is/isso/package.nix
index 0ffaead83077..71b4ab9a4d09 100644
--- a/pkgs/by-name/is/isso/package.nix
+++ b/pkgs/by-name/is/isso/package.nix
@@ -73,7 +73,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Commenting server similar to Disqus";
     mainProgram = "isso";
-    homepage = "https://posativ.org/isso/";
+    homepage = "https://isso-comments.de";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fgaz ];
   };
