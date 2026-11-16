From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ufoprocessor: 1.14.1 -> 1.14.2
Date: Mon, 16 Nov 2026 09:57:28 +0000
Message-ID: <588948.patch.cc5536daf669@nixpkgs.nixlore.dev>
In-Reply-To: <588948@nixpkgs.nixlore.dev>
References: <588948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588948/commits/cc5536daf669cd3cd38ca1e5a06491a5e2136f16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ufoprocessor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ufoprocessor/default.nix b/pkgs/development/python-modules/ufoprocessor/default.nix
index a87963fba9b6..fd6378fe3945 100644
--- a/pkgs/development/python-modules/ufoprocessor/default.nix
+++ b/pkgs/development/python-modules/ufoprocessor/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "ufoprocessor";
-  version = "1.14.1";
+  version = "1.14.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-/TjTzDWblBcbqNP9weTe/eIgas70+X11tIUDu4rAOwE=";
+    hash = "sha256-sMT0KwkDsHceSZBkiV0GYSGkgqwGD0a3jcAMXywyKOU=";
   };
 
   build-system = [ setuptools-scm ];
