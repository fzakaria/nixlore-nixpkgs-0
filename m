From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywebview: 6.1 -> 6.2.1
Date: Fri, 17 Apr 2026 16:28:30 +0000
Message-ID: <510959.patch.7484ffeba0d6@nixpkgs.nixlore.dev>
In-Reply-To: <510959@nixpkgs.nixlore.dev>
References: <510959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510959/commits/7484ffeba0d62ae3ec90e3601b19cd27d3217392
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywebview/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
index 1a304686845d..52c64035f575 100644
--- a/pkgs/development/python-modules/pywebview/default.nix
+++ b/pkgs/development/python-modules/pywebview/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "pywebview";
-  version = "6.1";
+  version = "6.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "r0x0r";
     repo = "pywebview";
     tag = version;
-    hash = "sha256-vqdJRxZbHNu2Sq318RnJjzDjYRRCSiO72WM+flKwW7g=";
+    hash = "sha256-4ZwhwNJjm0G5hsKptCrriefj0l2TGvIFMqL8lrgMTgA=";
   };
 
   build-system = [ setuptools-scm ];
