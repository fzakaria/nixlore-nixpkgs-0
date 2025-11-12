From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] python312Packages.mypy-boto3-ec2: 1.40.70 -> 1.40.71
Date: Wed, 12 Nov 2025 19:40:40 +0000
Message-ID: <461026.patch.dbe5d5b06f09@nixpkgs.nixlore.dev>
In-Reply-To: <461026@nixpkgs.nixlore.dev>
References: <461026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461026/commits/dbe5d5b06f09801c46d53172b017ddb6182fb49a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index fa6747b57f32..55f833ca4576 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -446,8 +446,8 @@ in
       "sha256-eKwS+FXicnxiHr2aTDG+ih6kDxQ24NLCkI9XPt2LjvQ=";
 
   mypy-boto3-ec2 =
-    buildMypyBoto3Package "ec2" "1.40.70"
-      "sha256-EJ5IzT94xK0LHX+zrrokeVUCyyWe0alp70xWZlrl49g=";
+    buildMypyBoto3Package "ec2" "1.40.71"
+      "sha256-ZjL46aT5I/JtznGQkGiPGAwW45lR+ehXQM5S0oJcSg0=";
 
   mypy-boto3-ec2-instance-connect =
     buildMypyBoto3Package "ec2-instance-connect" "1.40.57"
