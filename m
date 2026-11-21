From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] python3Packages.mypy-boto3-cloudfront: 1.44.7 -> 1.44.8
Date: Sat, 21 Nov 2026 17:58:51 +0000
Message-ID: <591392.patch.aacdc2d6f756@nixpkgs.nixlore.dev>
In-Reply-To: <591392@nixpkgs.nixlore.dev>
References: <591392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591392/commits/aacdc2d6f756c5e6d3b3f1c8acb503d1fffc5d24
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5b64c118c650..dd5d4603f473 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -227,8 +227,8 @@ in
       "sha256-KpBjrOrZ9N7hcQfE3OGQP/Ru08hiSHNDSMRv1kolMm4=";
 
   mypy-boto3-cloudfront =
-    buildMypyBoto3Package "cloudfront" "1.44.7"
-      "sha256-vZdT+olXU1kWPQlU2KVsjFmqXi2qrtRyVedSfNLC2DE=";
+    buildMypyBoto3Package "cloudfront" "1.44.8"
+      "sha256-MrIf62HUXoyEK7jiOuoxEU9FeA3C7cPPOGaeC7ceiMg=";
 
   mypy-boto3-cloudhsm =
     buildMypyBoto3Package "cloudhsm" "1.44.0"
