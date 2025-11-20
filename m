From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python312Packages.mypy-boto3-grafana: 1.40.54 -> 1.41.0
Date: Thu, 20 Nov 2025 13:42:53 +0000
Message-ID: <463479.patch.57fffe4d14e0@nixpkgs.nixlore.dev>
In-Reply-To: <463479@nixpkgs.nixlore.dev>
References: <463479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463479/commits/57fffe4d14e030bc309920a45926a9a71f8fd325
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ce3b95381f43..5d4e75fe0fa2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -577,8 +577,8 @@ in
     buildMypyBoto3Package "glue" "1.41.0"
       "sha256-uV3/B1d6VMzyE9AsFJTKYyW0OBnWgISCbU3bjX9zqxI=";
   mypy-boto3-grafana =
-    buildMypyBoto3Package "grafana" "1.40.54"
-      "sha256-GeYE+d3wv+KTcS0ve0ftTLXazGS5a5KMQmVMXMl9jtM=";
+    buildMypyBoto3Package "grafana" "1.41.0"
+      "sha256-VxPgHHmT0p2YQuCnVfi7pNIFuUEaNCBJkghTXqP6e1E=";
 
   mypy-boto3-greengrass =
     buildMypyBoto3Package "greengrass" "1.40.60"
