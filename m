From: "Artur Manuel" <amadaluzia@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typeguard: 4.5.1 -> 4.5.2
Date: Sat, 04 Jul 2026 02:39:13 +0000
Message-ID: <538293.patch.08ab5db96cf1@nixpkgs.nixlore.dev>
In-Reply-To: <538293@nixpkgs.nixlore.dev>
References: <538293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538293/commits/08ab5db96cf1f9a64099e7b6e04cbc047b1341cf
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typeguard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typeguard/default.nix b/pkgs/development/python-modules/typeguard/default.nix
index b1c969e2d398..cc0dc5cc565e 100644
--- a/pkgs/development/python-modules/typeguard/default.nix
+++ b/pkgs/development/python-modules/typeguard/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "typeguard";
-  version = "4.5.1";
+  version = "4.5.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9vjsu8gZybx0mYPMZ8AjkeFqm0O4sn8V3HDtfEoAcnQ=";
+    hash = "sha256-WhbcrCNQIDkpnJfIlBZRvDPX6ozEsvfWu7G1KPbupCM=";
   };
 
   outputs = [
