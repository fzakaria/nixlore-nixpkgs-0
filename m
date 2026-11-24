From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mypy-boto3-cloudfront: 1.44.8 -> 1.44.10
Date: Tue, 24 Nov 2026 09:23:47 +0000
Message-ID: <592499.patch.202dd0b17caf@nixpkgs.nixlore.dev>
In-Reply-To: <592499@nixpkgs.nixlore.dev>
References: <592499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592499/commits/202dd0b17caf6e74bffb490fb9599374c3ff3a52
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f5c83beebed7..25bec5795f24 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -227,8 +227,8 @@ in
       "sha256-KpBjrOrZ9N7hcQfE3OGQP/Ru08hiSHNDSMRv1kolMm4=";
 
   mypy-boto3-cloudfront =
-    buildMypyBoto3Package "cloudfront" "1.44.8"
-      "sha256-MrIf62HUXoyEK7jiOuoxEU9FeA3C7cPPOGaeC7ceiMg=";
+    buildMypyBoto3Package "cloudfront" "1.44.10"
+      "sha256-CXXY1ODkme49CVheAus99BA0aiEfzaUxPg98mRqR19k=";
 
   mypy-boto3-cloudhsm =
     buildMypyBoto3Package "cloudhsm" "1.44.0"
