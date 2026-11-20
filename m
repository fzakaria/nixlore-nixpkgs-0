From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] python3Packages.mypy-boto3-braket: 1.44.0 -> 1.44.6
Date: Fri, 20 Nov 2026 14:04:01 +0000
Message-ID: <590871.patch.ce52efe51e1f@nixpkgs.nixlore.dev>
In-Reply-To: <590871@nixpkgs.nixlore.dev>
References: <590871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590871/commits/ce52efe51e1fc0c522dd01d3634beb52761ff4e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 15e81e236479..e3f1a546f94e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -171,8 +171,8 @@ in
       "sha256-ptCCuAhNA7Wlw2yYqKHU3w8YwgGpl204dWllHSBMQR4=";
 
   mypy-boto3-braket =
-    buildMypyBoto3Package "braket" "1.44.0"
-      "sha256-aQhTdAcGRSH/h0PxSXrZov015MiYS7RrFHn+yfeiWOs=";
+    buildMypyBoto3Package "braket" "1.44.6"
+      "sha256-cYRWpMF4qCfTKptVywTExN+NL5jRtJfh04nYKKkKRl0=";
 
   mypy-boto3-budgets =
     buildMypyBoto3Package "budgets" "1.44.0"
