From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] python3Packages.mypy-boto3-elbv2: 1.44.7 -> 1.44.23
Date: Fri, 11 Dec 2026 07:49:35 +0000
Message-ID: <600660.patch.141feeb645b6@nixpkgs.nixlore.dev>
In-Reply-To: <600660@nixpkgs.nixlore.dev>
References: <600660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600660/commits/141feeb645b6c1add13b48874eb658433874e430
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 09cc546b8585..b548da1bcfe5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -491,8 +491,8 @@ in
       "sha256-8RIRHfVRtNpwN4FGXFPZ1eVgBIAHsRdEpSoxhHa1kWQ=";
 
   mypy-boto3-elbv2 =
-    buildMypyBoto3Package "elbv2" "1.44.7"
-      "sha256-NmQrphPzX2O3gcqVOzJLXK4pjvDP+8U1zzehG/P0b7k=";
+    buildMypyBoto3Package "elbv2" "1.44.23"
+      "sha256-ap8M4jItva0Tk/LYuy26YR7g1gUgq2EAN5ezJuN7egc=";
 
   mypy-boto3-emr =
     buildMypyBoto3Package "emr" "1.44.14"
