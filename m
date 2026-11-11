From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.mypy-boto3-gamelift: 1.43.113 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:54 +0000
Message-ID: <586486.patch.9d5102be163a@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/9d5102be163aca2ad0e36eae9316de2e1a030812
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 93b5ce8130d9..23e77e85d0c2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -559,8 +559,8 @@ in
       "sha256-m3bBAofXhyte1JvntpYk5WreusaMLtYfvvN/ARXE3sM=";
 
   mypy-boto3-gamelift =
-    buildMypyBoto3Package "gamelift" "1.43.113"
-      "sha256-yWNGPltF+ylULeusiCuNS/esHoflospv1+gCHDe1lYk=";
+    buildMypyBoto3Package "gamelift" "1.44.0"
+      "sha256-NJZKouvHCPF5weMysc3MQJ4uiY8265p/oUZpT9PvEGE=";
 
   mypy-boto3-glacier =
     buildMypyBoto3Package "glacier" "1.43.0"
