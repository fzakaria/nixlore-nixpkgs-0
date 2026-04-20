From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ratarmount: 1.2.2 -> 1.2.3
Date: Mon, 20 Apr 2026 01:38:13 +0000
Message-ID: <511618.patch.bca8329ee0bd@nixpkgs.nixlore.dev>
In-Reply-To: <511618@nixpkgs.nixlore.dev>
References: <511618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511618/commits/bca8329ee0bdbd3adb5b0d2291e4f226ed2b056e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ratarmount/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ratarmount/default.nix b/pkgs/development/python-modules/ratarmount/default.nix
index 1f5ab7316c5a..a846969bd124 100644
--- a/pkgs/development/python-modules/ratarmount/default.nix
+++ b/pkgs/development/python-modules/ratarmount/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "ratarmount";
-  version = "1.2.2";
+  version = "1.2.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TwZ11KxFYqQTrk04GCk2igLI9bUYqFJU8f8I2vvnq38=";
+    hash = "sha256-TlKUMPONamTsE/6rCA/xmhcJ0TGlTDcLsu5fFFMdyA4=";
   };
 
   pythonRelaxDeps = [ "python-xz" ];
