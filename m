From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] python3Packages.mypy-boto3-autoscaling: 1.44.0 -> 1.44.2
Date: Fri, 13 Nov 2026 10:14:11 +0000
Message-ID: <587596.patch.a7e7112ab384@nixpkgs.nixlore.dev>
In-Reply-To: <587596@nixpkgs.nixlore.dev>
References: <587596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587596/commits/a7e7112ab384f4a0039f5b16102b3ee0dec9971d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index dc2870a46dbd..0a194642ff1d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -147,8 +147,8 @@ in
       "sha256-44Ix439NagdB/Ui2MnK0S6bQKe1sswoOmeIcGETjF/o=";
 
   mypy-boto3-autoscaling =
-    buildMypyBoto3Package "autoscaling" "1.44.0"
-      "sha256-hEmy/yeG2cT16cdRgPwhu6s2GKDYChag3gmQPCmvgho=";
+    buildMypyBoto3Package "autoscaling" "1.44.2"
+      "sha256-XaAJioQ03JqkoqTFSXgiIRcjA04hPR5brb+6+/mVwdU=";
 
   mypy-boto3-autoscaling-plans =
     buildMypyBoto3Package "autoscaling-plans" "1.44.0"
