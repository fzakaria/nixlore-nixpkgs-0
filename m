From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-unifi-access: 1.6.1 -> 1.6.2
Date: Thu, 15 Oct 2026 21:30:38 +0000
Message-ID: <574618.patch.3f828d855a89@nixpkgs.nixlore.dev>
In-Reply-To: <574618@nixpkgs.nixlore.dev>
References: <574618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574618/commits/3f828d855a89212b617b77047d19260a311c9701
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-unifi-access/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-unifi-access/default.nix b/pkgs/development/python-modules/py-unifi-access/default.nix
index 1547b81efac5..00ae12061d51 100644
--- a/pkgs/development/python-modules/py-unifi-access/default.nix
+++ b/pkgs/development/python-modules/py-unifi-access/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-unifi-access";
-  version = "1.6.1";
+  version = "1.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "imhotep";
     repo = "py-unifi-access";
     tag = finalAttrs.version;
-    hash = "sha256-FLbZPeuF6QazBhuOz107+H2rAdbyuV7XJZziLDJajks=";
+    hash = "sha256-HClPb0Be7qDeGDQpF4na57CWX9l/gLayqxlXlsB/1pg=";
   };
 
   build-system = [ setuptools ];
