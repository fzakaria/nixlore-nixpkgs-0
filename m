From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.mypy-boto3-ecs: 1.42.94 -> 1.43.0
Date: Thu, 30 Apr 2026 06:59:24 +0000
Message-ID: <514972.patch.17ef4518a8d2@nixpkgs.nixlore.dev>
In-Reply-To: <514972@nixpkgs.nixlore.dev>
References: <514972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514972/commits/17ef4518a8d24251771a3049eef9cf39d9152082
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6ba4f3dae667..9aae5833d836 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -459,8 +459,8 @@ in
       "sha256-02BUkAFhr9sT8ohkJJFPYNni0O9/UI/G0GUee/Kx5Dw=";
 
   mypy-boto3-ecs =
-    buildMypyBoto3Package "ecs" "1.42.94"
-      "sha256-mvQIKuN6zhb7nmS4kejdpv9QgdHrPCQ3Ru6H0nLnVJc=";
+    buildMypyBoto3Package "ecs" "1.43.0"
+      "sha256-r2UhnI0quhdur/l/5LxlaVSwgDYQGdR1KdwadfvuR2c=";
 
   mypy-boto3-efs =
     buildMypyBoto3Package "efs" "1.42.3"
