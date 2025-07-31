From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python312Packages.mypy-boto3-osis: 1.39.0 -> 1.39.15
Date: Thu, 31 Jul 2025 08:20:15 +0000
Message-ID: <429779.patch.551d0c79b483@nixpkgs.nixlore.dev>
In-Reply-To: <429779@nixpkgs.nixlore.dev>
References: <429779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429779/commits/551d0c79b483a6f69b563a2f3d5d84ff0695ef0b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 027b4f537404..e8b1bffc6765 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -990,8 +990,8 @@ rec {
       "sha256-Ntxi/vlYmPzqrO/Q+sTaOqGB/gnaIThrEcrdcmNawBo=";
 
   mypy-boto3-osis =
-    buildMypyBoto3Package "osis" "1.39.0"
-      "sha256-V9cGwQuN8vJTENA/8Tn0+C0s08VcwuH0ZngMUKh6voM=";
+    buildMypyBoto3Package "osis" "1.39.15"
+      "sha256-2CyrEtINnLIV9qUPrPgDwD4YDXSjlTBPQtHEMohB2Bg=";
 
   mypy-boto3-outposts =
     buildMypyBoto3Package "outposts" "1.39.9"
