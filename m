From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.luma-core: 2.5.1 -> 2.5.2
Date: Mon, 24 Nov 2025 01:03:52 +0000
Message-ID: <464422.patch.6223c4ec8a57@nixpkgs.nixlore.dev>
In-Reply-To: <464422@nixpkgs.nixlore.dev>
References: <464422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464422/commits/6223c4ec8a57391d294587cb0e773f2ea76a5dc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/luma-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/luma-core/default.nix b/pkgs/development/python-modules/luma-core/default.nix
index ee22a148c061..3e51efd37cca 100644
--- a/pkgs/development/python-modules/luma-core/default.nix
+++ b/pkgs/development/python-modules/luma-core/default.nix
@@ -12,12 +12,12 @@
 }:
 buildPythonPackage rec {
   pname = "luma-core";
-  version = "2.5.1";
+  version = "2.5.2";
 
   src = fetchPypi {
     pname = "luma_core";
     inherit version;
-    hash = "sha256-m4j76GiYnsRHfiEP4pk+d0p0Jdfeg3iBQQn5i+MsplM=";
+    hash = "sha256-Lkb4dW3OSdO1OT2re1IcO8ba1vXmpiCLVbygtxGt+zE=";
   };
 
   build-system = [ setuptools ];
