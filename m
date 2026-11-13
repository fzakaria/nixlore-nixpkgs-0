From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] python3Packages.mypy-boto3-route53: 1.44.0 -> 1.44.2
Date: Fri, 13 Nov 2026 10:14:24 +0000
Message-ID: <587596.patch.7e7ef8e812f5@nixpkgs.nixlore.dev>
In-Reply-To: <587596@nixpkgs.nixlore.dev>
References: <587596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587596/commits/7e7ef8e812f5e87afa366e7de2119b910ac30c6a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index bbbc14cb81ec..56c68ced8c4c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1130,8 +1130,8 @@ in
       "sha256-ix5rfd4ctTpet5Dnak4e3upJgNo0/lS4aHK4/ZpKHjo=";
 
   mypy-boto3-route53 =
-    buildMypyBoto3Package "route53" "1.44.0"
-      "sha256-4X0LZ5ogGmwoeiaEb4M356Xh89nDi17K8J1st253jLY=";
+    buildMypyBoto3Package "route53" "1.44.2"
+      "sha256-WAoy6QRNuVBAilxWaDrAVbQWfacyTb9Dync/zWr+42w=";
 
   mypy-boto3-route53-recovery-cluster =
     buildMypyBoto3Package "route53-recovery-cluster" "1.44.0"
