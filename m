From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mypy-boto3-fsx: 1.44.8 -> 1.44.10
Date: Tue, 24 Nov 2026 09:23:48 +0000
Message-ID: <592499.patch.d207ad01d764@nixpkgs.nixlore.dev>
In-Reply-To: <592499@nixpkgs.nixlore.dev>
References: <592499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592499/commits/d207ad01d764ba21a8c723b242c2566ce5e0a9ce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 25bec5795f24..9889740445fb 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -555,8 +555,8 @@ in
       "sha256-V70JqgPlOtU+lsR89qwV9RIeUXDFTz+mGaF0ojGCrHQ=";
 
   mypy-boto3-fsx =
-    buildMypyBoto3Package "fsx" "1.44.8"
-      "sha256-JChNTst6ZhnoglJRJSMhR1/H02wh566RPPob3MWE/D0=";
+    buildMypyBoto3Package "fsx" "1.44.10"
+      "sha256-rYb9zHFExmkHJdjvltHqItz4EUw1buAQ5tiZ35vdYHU=";
 
   mypy-boto3-gamelift =
     buildMypyBoto3Package "gamelift" "1.44.0"
