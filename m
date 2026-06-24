From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.translate-toolkit: 3.19.11 -> 3.20.0
Date: Wed, 24 Jun 2026 23:10:44 +0000
Message-ID: <535100.patch.2248a08a4cc3@nixpkgs.nixlore.dev>
In-Reply-To: <535100@nixpkgs.nixlore.dev>
References: <535100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535100/commits/2248a08a4cc3889e043ae761598a33521bf9cb21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/translate-toolkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/translate-toolkit/default.nix b/pkgs/development/python-modules/translate-toolkit/default.nix
index de0e669b4cca..1686e4d06931 100644
--- a/pkgs/development/python-modules/translate-toolkit/default.nix
+++ b/pkgs/development/python-modules/translate-toolkit/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "translate-toolkit";
-  version = "3.19.11";
+  version = "3.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "translate";
     repo = "translate";
     tag = finalAttrs.version;
-    hash = "sha256-+94oo6IYnRR4jnR60C3WNjesK6Tk6jND3xsYyx6sw0U=";
+    hash = "sha256-vVS9UK1p+abOiyzKbfHSharrMsZ8dIGXf79UUqYa03o=";
   };
 
   build-system = [ setuptools-scm ];
