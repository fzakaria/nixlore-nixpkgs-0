From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.aiobotocore: 2.23.2 -> 2.24.2
Date: Sat, 06 Sep 2025 04:24:33 +0000
Message-ID: <440582.patch.9545cf3c7448@nixpkgs.nixlore.dev>
In-Reply-To: <440582@nixpkgs.nixlore.dev>
References: <440582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440582/commits/9545cf3c74482f775f0b4c478cb9b5ef260e9f35
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiobotocore/compare/2.23.2...2.24.2

Changelog: https://github.com/aio-libs/aiobotocore/blob/2.24.2/CHANGES.rst
---
 pkgs/development/python-modules/aiobotocore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
index d9afb4a006cb..9be2133c4040 100644
--- a/pkgs/development/python-modules/aiobotocore/default.nix
+++ b/pkgs/development/python-modules/aiobotocore/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "aiobotocore";
-  version = "2.23.2";
+  version = "2.24.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiobotocore";
     tag = version;
-    hash = "sha256-3aqA+zjXgYGqDRF0x2eS458A0N7Dmc0tfOcnukjf0DM=";
+    hash = "sha256-Kt/+LboMMurZ00gVYSDCPLJXKPtuyXOTtOgSCUIR9Ho=";
   };
 
   # Relax version constraints: aiobotocore works with newer botocore versions
