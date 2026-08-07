From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linode-api4: 5.46.0 -> 5.46.1
Date: Fri, 07 Aug 2026 08:36:05 +0000
Message-ID: <550114.patch.0fbfbe1a1744@nixpkgs.nixlore.dev>
In-Reply-To: <550114@nixpkgs.nixlore.dev>
References: <550114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550114/commits/0fbfbe1a17443dadfc888a66b861874badc8d14b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linode/linode_api4-python/compare/v5.46.0...v5.46.1

Changelog: https://github.com/linode/linode_api4-python/releases/tag/v5.46.1
---
 pkgs/development/python-modules/linode-api4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linode-api4/default.nix b/pkgs/development/python-modules/linode-api4/default.nix
index dd33853fbe9d..35068a5282ce 100644
--- a/pkgs/development/python-modules/linode-api4/default.nix
+++ b/pkgs/development/python-modules/linode-api4/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "linode-api4";
-  version = "5.46.0";
+  version = "5.46.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "linode";
     repo = "linode_api4-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d9VgHHbyEcFHy3bM2KpuwUN3Su7ABYqYRWL+nOZ1Xd4=";
+    hash = "sha256-3nWRWufvUm3o2f1uEUh2QDIYGq4eRWZUnLzv3KF2VyM=";
   };
 
   build-system = [ setuptools ];
