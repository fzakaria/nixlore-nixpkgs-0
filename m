From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] python312Packages.mypy-boto3-ec2: 1.40.71 -> 1.40.73
Date: Fri, 14 Nov 2025 18:07:45 +0000
Message-ID: <461656.patch.2624cd9dae30@nixpkgs.nixlore.dev>
In-Reply-To: <461656@nixpkgs.nixlore.dev>
References: <461656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461656/commits/2624cd9dae30029d8abc6eed01cb4ef2e9ff6f4f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index cf8641e0614a..a238b74d74d3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -446,8 +446,8 @@ in
       "sha256-eKwS+FXicnxiHr2aTDG+ih6kDxQ24NLCkI9XPt2LjvQ=";
 
   mypy-boto3-ec2 =
-    buildMypyBoto3Package "ec2" "1.40.71"
-      "sha256-ZjL46aT5I/JtznGQkGiPGAwW45lR+ehXQM5S0oJcSg0=";
+    buildMypyBoto3Package "ec2" "1.40.73"
+      "sha256-5JCWNNQmMAingTzrFnBeZDNpYsnsFgakhZULQRw7wH8=";
 
   mypy-boto3-ec2-instance-connect =
     buildMypyBoto3Package "ec2-instance-connect" "1.40.57"
