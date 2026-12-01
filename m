From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boto3-stubs: 1.44.15 -> 1.44.16
Date: Tue, 01 Dec 2026 23:00:24 +0000
Message-ID: <596324.patch.90526bb35844@nixpkgs.nixlore.dev>
In-Reply-To: <596324@nixpkgs.nixlore.dev>
References: <596324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596324/commits/90526bb35844a5380fc87511456050bee8bcb562
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 4e661c4c3809..a6e4c5015a65 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.15";
+  version = "1.44.16";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-Ue+1WzvrBgrMJqxtkdL8CNetyfVQsn0wniO5QUjApao=";
+    hash = "sha256-AQrmLBKChZcQf7u2wL+upfBwquriBsjidz8rm/vND5k=";
   };
 
   build-system = [ setuptools ];
