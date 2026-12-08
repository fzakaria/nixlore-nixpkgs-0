From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.mypy-boto3-storagegateway: 1.44.0 -> 1.44.20
Date: Tue, 08 Dec 2026 07:50:36 +0000
Message-ID: <599102.patch.af09ef3d8f9d@nixpkgs.nixlore.dev>
In-Reply-To: <599102@nixpkgs.nixlore.dev>
References: <599102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599102/commits/af09ef3d8f9dfb8e33b72577071a27ce3e12224d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c79841e4aa4c..f81a24a3549d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1322,8 +1322,8 @@ in
       "sha256-NHuisoBr97bgHPpdco4A5M6vH0Rwi8J/IjJ2jROhpAI=";
 
   mypy-boto3-storagegateway =
-    buildMypyBoto3Package "storagegateway" "1.44.0"
-      "sha256-WlOyKZoXsncOjsoSVckNkR1xeRf0Ff7NiYYTpyCbs6E=";
+    buildMypyBoto3Package "storagegateway" "1.44.20"
+      "sha256-bgVVnPSYEtiNPfPfeaDJQ9mYCis4q9rtjFbSicNMaus=";
 
   mypy-boto3-sts =
     buildMypyBoto3Package "sts" "1.44.17"
