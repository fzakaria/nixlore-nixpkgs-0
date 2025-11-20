From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python312Packages.mypy-boto3-evidently: 1.40.55 -> 1.41.0
Date: Thu, 20 Nov 2025 13:42:39 +0000
Message-ID: <463479.patch.7584d6550ca9@nixpkgs.nixlore.dev>
In-Reply-To: <463479@nixpkgs.nixlore.dev>
References: <463479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463479/commits/7584d6550ca9df305d28d244ca41be07fc9d3c2f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 423267781e02..4a9bc113585f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -522,8 +522,8 @@ in
       "sha256-J/+rSj7h7kjFMikn25IO7b/6pGGhFRTZ5vmRUPFkQvw=";
 
   mypy-boto3-evidently =
-    buildMypyBoto3Package "evidently" "1.40.55"
-      "sha256-r71o2OkpgGBxh5gy23+OFHqCU0QI6Z/rQSBjDagMfB0=";
+    buildMypyBoto3Package "evidently" "1.41.0"
+      "sha256-tmSa+gqvJpOI0MlVcL9InKJD7He8rmXq/DAAH5pJdg0=";
 
   mypy-boto3-finspace =
     buildMypyBoto3Package "finspace" "1.40.55"
