From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] python3Packages.mypy-boto3-acm: 1.44.7 -> 1.44.14
Date: Mon, 30 Nov 2026 07:29:27 +0000
Message-ID: <595438.patch.9d59e9dd351f@nixpkgs.nixlore.dev>
In-Reply-To: <595438@nixpkgs.nixlore.dev>
References: <595438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595438/commits/9d59e9dd351f6db59f09a5aa1f864ca8977fdd97
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index eda6f9720999..a2458a4c1162 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -51,8 +51,8 @@ in
       "sha256-Jncyct0wM9xOdJluWEuRuMNYnYJH+8dBuhCDpEs9X7g=";
 
   mypy-boto3-acm =
-    buildMypyBoto3Package "acm" "1.44.7"
-      "sha256-8dp5zJQuCPnPwmA5PH3iEvGEcr6MFOPCNM4nDCe5VAg=";
+    buildMypyBoto3Package "acm" "1.44.14"
+      "sha256-88vT/LKzDnhu3pK5CIDfzibnpo+zDL91rjiXeecrHEg=";
 
   mypy-boto3-acm-pca =
     buildMypyBoto3Package "acm-pca" "1.44.1"
