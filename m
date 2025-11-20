From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python312Packages.mypy-boto3-dynamodbstreams: 1.40.59 -> 1.41.0
Date: Thu, 20 Nov 2025 13:42:19 +0000
Message-ID: <463479.patch.e8375bf3c93f@nixpkgs.nixlore.dev>
In-Reply-To: <463479@nixpkgs.nixlore.dev>
References: <463479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463479/commits/e8375bf3c93f51e35884a365aaf59bd849ac9edb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7eeff4405439..08b72db67936 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -438,8 +438,8 @@ in
       "sha256-4WsEvKneH26nKcjovKFNDRSynLVrTB/WJrZ0WgenLqQ=";
 
   mypy-boto3-dynamodbstreams =
-    buildMypyBoto3Package "dynamodbstreams" "1.40.59"
-      "sha256-EjeOxjAJluU8bI7i6TbDpO2Jp5e3xhVS9VKho5SkK6c=";
+    buildMypyBoto3Package "dynamodbstreams" "1.41.0"
+      "sha256-juYy/1f6TuCecLxtt3HLwrvF2eBXoYnK4xTYxIUiveg=";
 
   mypy-boto3-ebs =
     buildMypyBoto3Package "ebs" "1.40.58"
