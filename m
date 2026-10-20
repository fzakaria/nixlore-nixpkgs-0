From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] python3Packages.mypy-boto3-ecs: 1.43.106 -> 1.43.115
Date: Tue, 20 Oct 2026 17:27:31 +0000
Message-ID: <576482.patch.e18dda2026f3@nixpkgs.nixlore.dev>
In-Reply-To: <576482@nixpkgs.nixlore.dev>
References: <576482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576482/commits/e18dda2026f360fc52aab7078df737875ea37f50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b481b90b324e..85d0ed7e05ca 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -459,8 +459,8 @@ in
       "sha256-02BUkAFhr9sT8ohkJJFPYNni0O9/UI/G0GUee/Kx5Dw=";
 
   mypy-boto3-ecs =
-    buildMypyBoto3Package "ecs" "1.43.106"
-      "sha256-aucOYPqDQYEtLG2CuPB8JtRYKQ8loA6jjo0ihw2tisk=";
+    buildMypyBoto3Package "ecs" "1.43.115"
+      "sha256-Lm0uiRBRuvrHJCpOxjW/9j3d1+0DULYh0sFMkuxQgnc=";
 
   mypy-boto3-efs =
     buildMypyBoto3Package "efs" "1.43.23"
