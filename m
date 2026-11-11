From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.mypy-boto3-fms: 1.43.110 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:49 +0000
Message-ID: <586486.patch.8b019e84171a@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/8b019e84171a4cdfb64f70fafa82391ffbb0b75c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f3ba038cd35f..cbf3758857ef 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -539,8 +539,8 @@ in
       "sha256-6vRlZkMB25BqngXqmYzhMUE9a7iX9SpxNv5deb1fZUo=";
 
   mypy-boto3-fms =
-    buildMypyBoto3Package "fms" "1.43.110"
-      "sha256-w1w/zCNTqncZGxswLIfTVO2PeK3ONnCsq7Th1vPbXhA=";
+    buildMypyBoto3Package "fms" "1.44.0"
+      "sha256-Lc421qeNx7oncCZ1rauYsOwqnHVLfooNdzu3hZm3xuI=";
 
   mypy-boto3-forecast =
     buildMypyBoto3Package "forecast" "1.43.0"
