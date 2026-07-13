From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rollbar: 1.3.0 -> 1.5.0
Date: Mon, 13 Jul 2026 15:42:16 +0000
Message-ID: <541502.patch.4b91a05e4d4c@nixpkgs.nixlore.dev>
In-Reply-To: <541502@nixpkgs.nixlore.dev>
References: <541502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541502/commits/4b91a05e4d4cef4fbf6043916f2fdd5aaa47e834
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rollbar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rollbar/default.nix b/pkgs/development/python-modules/rollbar/default.nix
index 5539bac1b4b8..9357976fae28 100644
--- a/pkgs/development/python-modules/rollbar/default.nix
+++ b/pkgs/development/python-modules/rollbar/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "rollbar";
-  version = "1.3.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-UZQC6sObzE+khIIYcva7GEl/t7bIEWcEeGfRdxTTs3k=";
+    hash = "sha256-GUCi4AeQHXAjAUvngqCYKOKCK4QqSw+QNIBs24Hgfww=";
   };
 
   build-system = [ setuptools ];
