From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-cs20151215: 7.4.0 -> 7.4.1
Date: Wed, 25 Nov 2026 15:28:04 +0000
Message-ID: <593132.patch.7cdf32229d18@nixpkgs.nixlore.dev>
In-Reply-To: <593132@nixpkgs.nixlore.dev>
References: <593132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593132/commits/7cdf32229d18fbd0035cc516ce8e06791b7f64d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-cs20151215/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
index 24bd2f62d956..7eb03d7075d4 100644
--- a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-cs20151215";
-  version = "7.4.0";
+  version = "7.4.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_cs20151215";
     inherit (finalAttrs) version;
-    hash = "sha256-38lVsIEXiZs69J9v64vxNfmPAEPXPs90unRec0y6M8A=";
+    hash = "sha256-yNwy863Z2FZFsEznoR0doIDY9wnxzRuhMx5K/inhrU8=";
   };
 
   build-system = [ setuptools ];
