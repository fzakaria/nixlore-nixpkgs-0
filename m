From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python312Packages.mypy-boto3-s3: 1.42.3 -> 1.42.10
Date: Tue, 16 Dec 2025 09:44:30 +0000
Message-ID: <471305.patch.f2b2c3d9c300@nixpkgs.nixlore.dev>
In-Reply-To: <471305@nixpkgs.nixlore.dev>
References: <471305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471305/commits/f2b2c3d9c300a19cbc96029f2003311d0fc88a50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 42f252cd1ab6..b645eb81f957 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1161,8 +1161,8 @@ in
       "sha256-4/Q39UsUYaluauoaLm6BOej+Krl2VbO1xKKo1orRIkI=";
 
   mypy-boto3-s3 =
-    buildMypyBoto3Package "s3" "1.42.3"
-      "sha256-JQe9+heCnx9CK4vzNNuDZomwUp++ZjWvTg86qnL5KAY=";
+    buildMypyBoto3Package "s3" "1.42.10"
+      "sha256-mkV1EktQDCnAI5GfF7Ai5mEJpWuiMY74rqs9DdLNF04=";
 
   mypy-boto3-s3control =
     buildMypyBoto3Package "s3control" "1.42.3"
