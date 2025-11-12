From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.biosppy: 2.2.3 -> 2.2.4
Date: Wed, 12 Nov 2025 00:27:23 +0000
Message-ID: <460814.patch.a5a18f9cd9ca@nixpkgs.nixlore.dev>
In-Reply-To: <460814@nixpkgs.nixlore.dev>
References: <460814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460814/commits/a5a18f9cd9ca045fffbb6c2e175474fc76b9bb30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biosppy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/biosppy/default.nix b/pkgs/development/python-modules/biosppy/default.nix
index afb93e5f30df..72169a353383 100644
--- a/pkgs/development/python-modules/biosppy/default.nix
+++ b/pkgs/development/python-modules/biosppy/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "biosppy";
-  version = "2.2.3";
+  version = "2.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scientisst";
     repo = "BioSPPy";
     tag = "v${version}";
-    hash = "sha256-R+3K8r+nzrCiZegxur/rf3/gDGhN9bVNMhlK94SHer0=";
+    hash = "sha256-ED25/4WmLbXfEfa4KuUJMN+Fc9hd/AdUqgw8mwQes8Y=";
   };
 
   build-system = [ setuptools ];
