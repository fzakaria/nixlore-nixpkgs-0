From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] python3Packages.mypy-boto3-workspaces: 1.44.1 -> 1.44.4
Date: Tue, 17 Nov 2026 08:47:08 +0000
Message-ID: <589403.patch.5d664f449a62@nixpkgs.nixlore.dev>
In-Reply-To: <589403@nixpkgs.nixlore.dev>
References: <589403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589403/commits/5d664f449a62341dac95af815e7bfa379c012788
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 384e75b86e9c..93b045cd2efb 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1422,8 +1422,8 @@ in
       "sha256-OmwRbATIB6dG3GsZRb3pMrcv2xXbcoxSLqFVXgRLoAc=";
 
   mypy-boto3-workspaces =
-    buildMypyBoto3Package "workspaces" "1.44.1"
-      "sha256-daXgHWDD6QvuhGQasG98EkWO/HjI3Wy3A7KgOa11Bfs=";
+    buildMypyBoto3Package "workspaces" "1.44.4"
+      "sha256-FgBRaajHC2n2GSrsV1h+VgiyU8TmA+IX5q2O0T1SxdM=";
 
   mypy-boto3-workspaces-web =
     buildMypyBoto3Package "workspaces-web" "1.44.0"
