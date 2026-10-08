From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] python3Packages.mypy-boto3-keyspaces: 1.43.0 -> 1.43.110
Date: Thu, 08 Oct 2026 05:40:53 +0000
Message-ID: <571617.patch.0b124b6c2a7b@nixpkgs.nixlore.dev>
In-Reply-To: <571617@nixpkgs.nixlore.dev>
References: <571617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571617/commits/0b124b6c2a7b05891ea99e05ba989cc8a46fb8ac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b7af1aeb902e..cd7fea469525 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -722,8 +722,8 @@ in
       "sha256-nRuz6nALSuBYT+OsbwaktaXj4g7zX6l3YopEKtwH1vo=";
 
   mypy-boto3-keyspaces =
-    buildMypyBoto3Package "keyspaces" "1.43.0"
-      "sha256-f36IwT8zw4RvLqbZgGas6euLVdKR5gJJl7eLBF8PjaE=";
+    buildMypyBoto3Package "keyspaces" "1.43.110"
+      "sha256-X/1VIwIRo/kTs6dU79xG/+P8mcnfJUjBAXYEzPsI2QY=";
 
   mypy-boto3-kinesis =
     buildMypyBoto3Package "kinesis" "1.43.101"
