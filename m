From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.mypy-boto3-rekognition: 1.43.0 -> 1.43.103
Date: Sat, 26 Sep 2026 08:50:33 +0000
Message-ID: <567102.patch.6b0e33c29cb8@nixpkgs.nixlore.dev>
In-Reply-To: <567102@nixpkgs.nixlore.dev>
References: <567102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567102/commits/6b0e33c29cb87ea2e3fec9e00fbf6adada620893
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4b4ebbf0d786..c67275f05ca5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1102,8 +1102,8 @@ in
       "sha256-qPiRg1TifdbOHPT1gOUJhvfMm/4/LMwiLAU/3FWrE/0=";
 
   mypy-boto3-rekognition =
-    buildMypyBoto3Package "rekognition" "1.43.0"
-      "sha256-yrq9Pk5zgOWfsYakcPdA0xqK+QVI8mRV2j3iy4fqBX0=";
+    buildMypyBoto3Package "rekognition" "1.43.103"
+      "sha256-PWX/QMTPoUfANbQYx8QeQSnpeQ/pGyJx9WV8fYehACA=";
 
   mypy-boto3-resiliencehub =
     buildMypyBoto3Package "resiliencehub" "1.43.0"
