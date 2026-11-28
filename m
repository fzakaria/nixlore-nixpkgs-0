From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.mypy-boto3-opensearch: 1.44.0 -> 1.44.13
Date: Sat, 28 Nov 2026 08:17:43 +0000
Message-ID: <594489.patch.7801316f1589@nixpkgs.nixlore.dev>
In-Reply-To: <594489@nixpkgs.nixlore.dev>
References: <594489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594489/commits/7801316f1589534ea69dbf60e37d47cf1b5d6e8e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index edafa45a0dff..f9f3e28cba86 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -966,8 +966,8 @@ in
       "sha256-aayMSJLVM6nYM56RpFTPjPf1A6b9eBV3Eo++jXevBn8=";
 
   mypy-boto3-opensearch =
-    buildMypyBoto3Package "opensearch" "1.44.0"
-      "sha256-1uFCXVFQsRWvR/RxRAdcFTnpY7UteriX8LzrDjrowes=";
+    buildMypyBoto3Package "opensearch" "1.44.13"
+      "sha256-FI2gjU1yY5/9avDso7Ist13RabFZYr4dnf+nw02zdv4=";
 
   mypy-boto3-opensearchserverless =
     buildMypyBoto3Package "opensearchserverless" "1.44.0"
