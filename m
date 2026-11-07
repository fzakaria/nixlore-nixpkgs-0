From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-gettext: 0.1.19 -> 0.1.20
Date: Sat, 07 Nov 2026 02:57:34 +0000
Message-ID: <584253.patch.3741bf2d0176@nixpkgs.nixlore.dev>
In-Reply-To: <584253@nixpkgs.nixlore.dev>
References: <584253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584253/commits/3741bf2d0176d5735e2ce7fa676e0d646460cdb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/setuptools-gettext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-gettext/default.nix b/pkgs/development/python-modules/setuptools-gettext/default.nix
index 2b36b62462a0..2387919792c6 100644
--- a/pkgs/development/python-modules/setuptools-gettext/default.nix
+++ b/pkgs/development/python-modules/setuptools-gettext/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "setuptools-gettext";
-  version = "0.1.19";
+  version = "0.1.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "breezy-team";
     repo = "setuptools-gettext";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0JFpoIUAZy89YVDAB1pb+x5tUO/Lo0DZzU5fNOLjm74=";
+    hash = "sha256-eJ86Z9b33uD3qnp79FbUT0lzbK8LBJni6rmubSXPunM=";
   };
 
   build-system = [ setuptools ];
