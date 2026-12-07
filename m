From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vsure: 2.10.1 -> 2.10.2
Date: Mon, 07 Dec 2026 15:53:31 +0000
Message-ID: <598808.patch.65764cc47a17@nixpkgs.nixlore.dev>
In-Reply-To: <598808@nixpkgs.nixlore.dev>
References: <598808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598808/commits/65764cc47a17666308fd3fb9b011fa95c37b74db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vsure/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vsure/default.nix b/pkgs/development/python-modules/vsure/default.nix
index e65c92061ddf..0c03057cb903 100644
--- a/pkgs/development/python-modules/vsure/default.nix
+++ b/pkgs/development/python-modules/vsure/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vsure";
-  version = "2.10.1";
+  version = "2.10.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-bYJpdSrTidyJ8rCFxGd2BxbPT5D1N9rGLXslQO/vKk8=";
+    hash = "sha256-jBHuMA8rfV7sspHnUpWZzjIIOV5IDEG3/Wij639J9vs=";
   };
 
   build-system = [ setuptools ];
