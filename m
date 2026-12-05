From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.mypy-boto3-customer-profiles: 1.44.15 -> 1.44.19
Date: Sat, 05 Dec 2026 10:28:45 +0000
Message-ID: <597879.patch.aff5b6e54e64@nixpkgs.nixlore.dev>
In-Reply-To: <597879@nixpkgs.nixlore.dev>
References: <597879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597879/commits/aff5b6e54e642e2696b39af923fe83cde3f2a25f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4af0256ea6b2..d45fe490d42d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -363,8 +363,8 @@ in
       "sha256-bSi5O0X+E8QhoKlKkT4CMOlmcc/SGlzxFxSwgmf4Raw=";
 
   mypy-boto3-customer-profiles =
-    buildMypyBoto3Package "customer-profiles" "1.44.15"
-      "sha256-usvPsftDAhnQTZ48UKRk/uECF71ZgRzBC2F2ik9avC8=";
+    buildMypyBoto3Package "customer-profiles" "1.44.19"
+      "sha256-/AZI6xkJoiE/XkhTkA575AlHuVUl1nZRKh85Zc9vhsA=";
 
   mypy-boto3-databrew =
     buildMypyBoto3Package "databrew" "1.44.0"
