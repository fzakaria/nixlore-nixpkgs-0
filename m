From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python3Packages.mypy-boto3-appfabric: 1.44.0 -> 1.44.19
Date: Sat, 05 Dec 2026 10:28:42 +0000
Message-ID: <597879.patch.9a8dba811e34@nixpkgs.nixlore.dev>
In-Reply-To: <597879@nixpkgs.nixlore.dev>
References: <597879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597879/commits/9a8dba811e3472f07f78f00d9638083de56e0df6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 8d2cf4766988..0b0649b6feca 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -95,8 +95,8 @@ in
       "sha256-QIHBuNdoUxZSMRWmkCjPFXSxHzx1/3n1ppOTkXSoT4A=";
 
   mypy-boto3-appfabric =
-    buildMypyBoto3Package "appfabric" "1.44.0"
-      "sha256-rNsoHTotxumn5u2Ea+0cF/BX1UD3SxEZdPcYWezjQpY=";
+    buildMypyBoto3Package "appfabric" "1.44.19"
+      "sha256-99FpDJW+31rzVl6uUuunf6hQjlpIdmog66D9bGsPaPs=";
 
   mypy-boto3-appflow =
     buildMypyBoto3Package "appflow" "1.44.0"
