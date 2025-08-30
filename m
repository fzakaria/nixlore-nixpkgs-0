From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.protobuf5: 5.29.4 -> 5.29.5
Date: Sat, 30 Aug 2025 02:23:17 +0000
Message-ID: <438490.patch.d866cfcbd779@nixpkgs.nixlore.dev>
In-Reply-To: <438490@nixpkgs.nixlore.dev>
References: <438490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438490/commits/d866cfcbd779a91bfcea62a1703cf38fb3b9ccb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/protocolbuffers/protobuf/compare/v5.29.4...v5.29.5
(cherry picked from commit 543daa48625890ec51e8ee6ebdb8851713eb0040)
---
 pkgs/development/python-modules/protobuf/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf/5.nix b/pkgs/development/python-modules/protobuf/5.nix
index c71acbec7717..8ea371e836c9 100644
--- a/pkgs/development/python-modules/protobuf/5.nix
+++ b/pkgs/development/python-modules/protobuf/5.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "protobuf";
-  version = "5.29.4";
+  version = "5.29.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Tx3815l7Me+PU+yCeB/0NKKL9x2RAt3eFNB2rc/HjJk=";
+    hash = "sha256-vBRjuv1LCSkhbDX0N6jihzGit/49mLt3pgDvztWhXIQ=";
   };
 
   build-system = [ setuptools ];
