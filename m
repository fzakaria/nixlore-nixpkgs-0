From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.braintree: 4.47.0 -> 4.48.0
Date: Mon, 26 Oct 2026 11:14:50 +0000
Message-ID: <579179.patch.af43a7715f6a@nixpkgs.nixlore.dev>
In-Reply-To: <579179@nixpkgs.nixlore.dev>
References: <579179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579179/commits/af43a7715f6ac8842f16e220efb28dbc58102c76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/braintree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/braintree/default.nix b/pkgs/development/python-modules/braintree/default.nix
index 629fb8bfd999..c37571e14764 100644
--- a/pkgs/development/python-modules/braintree/default.nix
+++ b/pkgs/development/python-modules/braintree/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "braintree";
-  version = "4.47.0";
+  version = "4.48.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "braintree";
     repo = "braintree_python";
     tag = finalAttrs.version;
-    hash = "sha256-Bpa6X9O/MbGNiV/WmUZJ9jA58PRWqjRPANxi6ERGNf4=";
+    hash = "sha256-lr8+xaGnEAZnuLwFQLK6mIZTy84HSGldd9b8hLE64hM=";
   };
 
   build-system = [ setuptools ];
