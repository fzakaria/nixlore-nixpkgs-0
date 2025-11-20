From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python312Packages.mypy-boto3-finspace: 1.40.55 -> 1.41.0
Date: Thu, 20 Nov 2025 13:42:40 +0000
Message-ID: <463479.patch.517fa8b855d6@nixpkgs.nixlore.dev>
In-Reply-To: <463479@nixpkgs.nixlore.dev>
References: <463479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463479/commits/517fa8b855d68b594d1eb88d4ad582ca22abf0ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4a9bc113585f..377786469084 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -526,8 +526,8 @@ in
       "sha256-tmSa+gqvJpOI0MlVcL9InKJD7He8rmXq/DAAH5pJdg0=";
 
   mypy-boto3-finspace =
-    buildMypyBoto3Package "finspace" "1.40.55"
-      "sha256-7P/MvdQjYmNgda7EZ8GSI0mLPe3o19ETSspd8wL23Ag=";
+    buildMypyBoto3Package "finspace" "1.41.0"
+      "sha256-V7LbRsfHAgqNcVyTJ7nuRQJbj31a2PWrVbSxiqASxlw=";
 
   mypy-boto3-finspace-data =
     buildMypyBoto3Package "finspace-data" "1.40.55"
