From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.mypy-boto3-customer-profiles: 1.43.12 -> 1.43.17
Date: Fri, 29 May 2026 07:12:05 +0000
Message-ID: <525451.patch.78bb808f2da2@nixpkgs.nixlore.dev>
In-Reply-To: <525451@nixpkgs.nixlore.dev>
References: <525451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525451/commits/78bb808f2da2d0ce2c77fc8c854d115206641d28
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 331cbe0825e0..1bfe7b0f3dc7 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -363,8 +363,8 @@ in
       "sha256-pi0hMLpgYGrNU0/infONBg2WmES6NV0tfPgTjuRtWXk=";
 
   mypy-boto3-customer-profiles =
-    buildMypyBoto3Package "customer-profiles" "1.43.12"
-      "sha256-oOc34HWsr7PyUpweMBi3pjorIWKFbi5qNXDdPBF2VXA=";
+    buildMypyBoto3Package "customer-profiles" "1.43.17"
+      "sha256-+/r5ocaFv/4ZF0PpJMSoGeZtiE3nkqaMLzG+sECyNss=";
 
   mypy-boto3-databrew =
     buildMypyBoto3Package "databrew" "1.43.0"
