From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] python3Packages.mypy-boto3-secretsmanager: 1.44.0 -> 1.44.2
Date: Fri, 13 Nov 2026 10:14:26 +0000
Message-ID: <587596.patch.5cc3d426852f@nixpkgs.nixlore.dev>
In-Reply-To: <587596@nixpkgs.nixlore.dev>
References: <587596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587596/commits/5cc3d426852f3acafda88642d933f42e75c77abd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e8a70f459097..397aa8aef3fa 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1214,8 +1214,8 @@ in
       "sha256-4iBbL9h4cOuhRmjT01xE6+/AZ2k7a0Rm1a2GvYppi0k=";
 
   mypy-boto3-secretsmanager =
-    buildMypyBoto3Package "secretsmanager" "1.44.0"
-      "sha256-8YJB3c9xc7yc1cre93eJGEi4tBJymv1eTGgbT5jIiRU=";
+    buildMypyBoto3Package "secretsmanager" "1.44.2"
+      "sha256-KYvP/b/4W/Xb4C/3tETyr/RhEODX/+VynOii8zxWz6U=";
 
   mypy-boto3-securityhub =
     buildMypyBoto3Package "securityhub" "1.44.0"
