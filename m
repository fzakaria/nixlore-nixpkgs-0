From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python312Packages.mypy-boto3-forecast: 1.40.17 -> 1.40.60
Date: Tue, 28 Oct 2025 00:08:53 +0000
Message-ID: <456331.patch.ee6c74e104d1@nixpkgs.nixlore.dev>
In-Reply-To: <456331@nixpkgs.nixlore.dev>
References: <456331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456331/commits/ee6c74e104d10355e4c99aca7f6ab15580ebcd51
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 432a5bb12e64..07201ee265d0 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -546,8 +546,8 @@ in
       "sha256-yBhVmfeAexcJzkxC3AdtWOC4PjCoTDozxYT6qrgEHJ8=";
 
   mypy-boto3-forecast =
-    buildMypyBoto3Package "forecast" "1.40.17"
-      "sha256-PMEWvzCP8gTKwsV9oIjqIB7jIMDZDjLqdPO/G7nnfDc=";
+    buildMypyBoto3Package "forecast" "1.40.60"
+      "sha256-2Ss/RklPHOle20l+feRjCS+fwgK5G1v2xhQsL20lDkM=";
 
   mypy-boto3-forecastquery =
     buildMypyBoto3Package "forecastquery" "1.40.57"
