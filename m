From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] python3Packages.mypy-boto3-ecs: 1.42.79 -> 1.42.81
Date: Wed, 01 Apr 2026 13:53:24 +0000
Message-ID: <505703.patch.7c2c4b478976@nixpkgs.nixlore.dev>
In-Reply-To: <505703@nixpkgs.nixlore.dev>
References: <505703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505703/commits/7c2c4b478976c2a4b0f9dc1ef38a7fef6b8b2929
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 28a165c4bfde..3e6d8be843e8 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -459,8 +459,8 @@ in
       "sha256-syjw4M02YXRXsJpM3e7OikE3sSTl/hIIJ3857PP2BII=";
 
   mypy-boto3-ecs =
-    buildMypyBoto3Package "ecs" "1.42.79"
-      "sha256-qNwhq5px+DbifDPRN0VeHk0j7AzWSxgiXkvKovyHIQE=";
+    buildMypyBoto3Package "ecs" "1.42.81"
+      "sha256-EnznWAkVPpCLKGOtTYUdIiXvQfBzU9jX7eNaeuw/eg0=";
 
   mypy-boto3-efs =
     buildMypyBoto3Package "efs" "1.42.3"
