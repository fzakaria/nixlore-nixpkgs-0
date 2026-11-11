From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.mypy-boto3-emr: 1.43.124 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:41 +0000
Message-ID: <586486.patch.d03ccea9a5dc@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/d03ccea9a5dcb4cce12dcb4fe1108adff2ad5eca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2b637fedc68f..a9b8c4440c46 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -495,8 +495,8 @@ in
       "sha256-DMqMxg82PMIuyumvdroD1y4Mt1lDX//+A8IEGdIDAy0=";
 
   mypy-boto3-emr =
-    buildMypyBoto3Package "emr" "1.43.124"
-      "sha256-/BHtLG4b1uLSuQkbJleHFof7/nkxvMqgdoR43CT+V8E=";
+    buildMypyBoto3Package "emr" "1.44.0"
+      "sha256-ac1scacBklkpXE7Cs8dckA6cY1G8WFg2ZfvCdfjjh2M=";
 
   mypy-boto3-emr-containers =
     buildMypyBoto3Package "emr-containers" "1.43.115"
