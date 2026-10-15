From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] python3Packages.mypy-boto3-dynamodbstreams: 1.43.0 -> 1.43.114
Date: Thu, 15 Oct 2026 13:52:13 +0000
Message-ID: <574463.patch.d8f2b428312e@nixpkgs.nixlore.dev>
In-Reply-To: <574463@nixpkgs.nixlore.dev>
References: <574463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574463/commits/d8f2b428312e12c1a0ab47321168194fda4f70c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 850cb7602e23..6679ccd10710 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -435,8 +435,8 @@ in
       "sha256-tRRy8nq1XIPZgyac/y5hje6SOFHEM7fJM9IaD4sOGL4=";
 
   mypy-boto3-dynamodbstreams =
-    buildMypyBoto3Package "dynamodbstreams" "1.43.0"
-      "sha256-iSYi24MTQ+NNQH1e/bvJMD6NVQ/qV/OY49SSpTLwdDo=";
+    buildMypyBoto3Package "dynamodbstreams" "1.43.114"
+      "sha256-nUojDNjrOgLTOih2LBoVdSc5//h6z9ExUtCmjESjFC8=";
 
   mypy-boto3-ebs =
     buildMypyBoto3Package "ebs" "1.43.0"
