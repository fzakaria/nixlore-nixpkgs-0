From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] python312Packages.mypy-boto3-elbv2: 1.40.53 -> 1.40.73
Date: Fri, 14 Nov 2025 18:07:47 +0000
Message-ID: <461656.patch.5f544c0e99a2@nixpkgs.nixlore.dev>
In-Reply-To: <461656@nixpkgs.nixlore.dev>
References: <461656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461656/commits/5f544c0e99a2920efcd1d147fa42c7b9428d07c3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d294e7a1a57f..d8b218eb1ca3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -494,8 +494,8 @@ in
       "sha256-Qu/jsynDkXXBRBnJGNqKtmr4aSPwiFJvuFxEqZco428=";
 
   mypy-boto3-elbv2 =
-    buildMypyBoto3Package "elbv2" "1.40.53"
-      "sha256-TGc78KsQ4y8QSFutN+/cj/gr2iJWi7fYh52OYFCFwho=";
+    buildMypyBoto3Package "elbv2" "1.40.73"
+      "sha256-tOq1qNEVMNj1jCTDj5Io+si/PdPQnXfD8ukbe+m2dFA=";
 
   mypy-boto3-emr =
     buildMypyBoto3Package "emr" "1.40.64"
