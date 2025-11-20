From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python312Packages.mypy-boto3-forecast: 1.40.60 -> 1.41.0
Date: Thu, 20 Nov 2025 13:42:45 +0000
Message-ID: <463479.patch.2184aaca0d0f@nixpkgs.nixlore.dev>
In-Reply-To: <463479@nixpkgs.nixlore.dev>
References: <463479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463479/commits/2184aaca0d0fd79b51e60521c0d391e6ae8f8243
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e2ac3e7d62c1..c8443978e13b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -546,8 +546,8 @@ in
       "sha256-7z5KU5LQfIvshh4aEtTy8t/SApsczquNK0wLEmu1weI=";
 
   mypy-boto3-forecast =
-    buildMypyBoto3Package "forecast" "1.40.60"
-      "sha256-2Ss/RklPHOle20l+feRjCS+fwgK5G1v2xhQsL20lDkM=";
+    buildMypyBoto3Package "forecast" "1.41.0"
+      "sha256-FCblXzJG3xztKCa+NYGKqdMKkJ71IdXcV8EjS8B+2ok=";
 
   mypy-boto3-forecastquery =
     buildMypyBoto3Package "forecastquery" "1.40.57"
