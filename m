From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools-gettext: 0.1.18 -> 0.1.19
Date: Sat, 03 Oct 2026 06:15:11 +0000
Message-ID: <569678.patch.840b22568491@nixpkgs.nixlore.dev>
In-Reply-To: <569678@nixpkgs.nixlore.dev>
References: <569678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569678/commits/840b22568491885bad457f2da5eeeca2d8113726
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/setuptools-gettext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-gettext/default.nix b/pkgs/development/python-modules/setuptools-gettext/default.nix
index b36759e03fd2..2b36b62462a0 100644
--- a/pkgs/development/python-modules/setuptools-gettext/default.nix
+++ b/pkgs/development/python-modules/setuptools-gettext/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "setuptools-gettext";
-  version = "0.1.18";
+  version = "0.1.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "breezy-team";
     repo = "setuptools-gettext";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IhlJ+g4ppHzG6n0OawvZULm9DqyDm2mjiXmc2ft+xXU=";
+    hash = "sha256-0JFpoIUAZy89YVDAB1pb+x5tUO/Lo0DZzU5fNOLjm74=";
   };
 
   build-system = [ setuptools ];
