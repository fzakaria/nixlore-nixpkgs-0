From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3-credentials: 0.16.1 -> 0.17
Date: Wed, 17 Dec 2025 02:30:05 +0000
Message-ID: <471537.patch.a3640fec1080@nixpkgs.nixlore.dev>
In-Reply-To: <471537@nixpkgs.nixlore.dev>
References: <471537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471537/commits/a3640fec10800374c7d102cdc1548a64a5a7e1e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/s3-credentials/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/s3-credentials/default.nix b/pkgs/development/python-modules/s3-credentials/default.nix
index a8eac52ca3dc..95a1a78b4f81 100644
--- a/pkgs/development/python-modules/s3-credentials/default.nix
+++ b/pkgs/development/python-modules/s3-credentials/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "s3-credentials";
-  version = "0.16.1";
+  version = "0.17";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "simonw";
     repo = "s3-credentials";
     tag = version;
-    hash = "sha256-TuGrKSfnn0CSMpRxdCM6C446z+y9d2ZLB7+wSCxSqP4=";
+    hash = "sha256-zDolFoil/oTmvFDGVF+cLTgCpfigvvEW2UuVdIN2pYM=";
   };
 
   build-system = [ setuptools ];
