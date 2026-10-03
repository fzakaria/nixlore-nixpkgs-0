From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findent: correct homepage
Date: Sat, 03 Oct 2026 12:24:43 +0000
Message-ID: <569780.patch.e93122e9c7ee@nixpkgs.nixlore.dev>
In-Reply-To: <569780@nixpkgs.nixlore.dev>
References: <569780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569780/commits/e93122e9c7eea15baa5d4adbff3cf9e359329dec
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/findent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/findent/package.nix b/pkgs/by-name/fi/findent/package.nix
index 08e5327aa3eb..b78ee6bf4029 100644
--- a/pkgs/by-name/fi/findent/package.nix
+++ b/pkgs/by-name/fi/findent/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Fortran source code formatter";
-    homepage = "https://sourceforge.net/findent/";
+    homepage = "https://sourceforge.net/projects/findent/";
     license = lib.licenses.bsd3;
     mainProgram = "findent";
     maintainers = with lib.maintainers; [ sheepforce ];
