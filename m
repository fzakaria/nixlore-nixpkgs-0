From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.mypy-boto3-es: 1.43.47 -> 1.43.127
Date: Tue, 10 Nov 2026 11:36:34 +0000
Message-ID: <586051.patch.aed44b69d3cb@nixpkgs.nixlore.dev>
In-Reply-To: <586051@nixpkgs.nixlore.dev>
References: <586051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586051/commits/aed44b69d3cbb8840b5fe2a63ee4bb1bcdad9cce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index cd26aa78916d..5ae8f4afd46c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -511,8 +511,8 @@ in
       "sha256-kvrpSJ/opDyYAyGrVZzHxKFG78wx90Glha7+IOMwg3E=";
 
   mypy-boto3-es =
-    buildMypyBoto3Package "es" "1.43.47"
-      "sha256-5oCX/SqzPteV6nkys8NQXuFB5AX9VURIidU4MBmJil8=";
+    buildMypyBoto3Package "es" "1.43.127"
+      "sha256-27qvyeJapDu9OdTBHj2S+NR+Q9j0m/pXjoK3z2+S1HM=";
 
   mypy-boto3-events =
     buildMypyBoto3Package "events" "1.43.102"
