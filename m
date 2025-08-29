From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/68] python312Packages.mypy-boto3-lakeformation: 1.40.0 -> 1.40.19
Date: Fri, 29 Aug 2025 10:15:08 +0000
Message-ID: <438208.patch.5579c47f97a1@nixpkgs.nixlore.dev>
In-Reply-To: <438208@nixpkgs.nixlore.dev>
References: <438208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438208/commits/5579c47f97a1128ec6e76c9cb07616b207f856d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0d29dd42103d..8e33280c43d3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -765,8 +765,8 @@ rec {
       "sha256-n6tXvgy1xKbgCFW1Ynx0N5gGhLSG2GaTqF+Nf1lKfg8=";
 
   mypy-boto3-lakeformation =
-    buildMypyBoto3Package "lakeformation" "1.40.0"
-      "sha256-UvToP81b2XL33qRD3eLTGq5CkQ/oOL1zczX64ibzkLY=";
+    buildMypyBoto3Package "lakeformation" "1.40.19"
+      "sha256-NMF0B6cBjIFJl7CKrwxj89oFJeYnDhpdkmCTJdXa3w0=";
 
   mypy-boto3-lambda =
     buildMypyBoto3Package "lambda" "1.40.7"
