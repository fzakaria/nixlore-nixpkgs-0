From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pwkit: 1.2.2 -> 1.3.1
Date: Thu, 07 May 2026 08:04:47 +0000
Message-ID: <517581.patch.dc9bc47f03dc@nixpkgs.nixlore.dev>
In-Reply-To: <517581@nixpkgs.nixlore.dev>
References: <517581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517581/commits/dc9bc47f03dcdb66e91c7440dd7ebb2639c916de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pwkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwkit/default.nix b/pkgs/development/python-modules/pwkit/default.nix
index 1fbc0c029dad..4f7739a496f0 100644
--- a/pkgs/development/python-modules/pwkit/default.nix
+++ b/pkgs/development/python-modules/pwkit/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pwkit";
-  version = "1.2.2";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pkgw";
     repo = "pwkit";
     tag = "pwkit@${version}";
-    hash = "sha256-FEMPHdXj2XCV5fCcdJsVpDMsJntP6zp1yFkjv1ov478=";
+    hash = "sha256-lEa1AWBhevCOBiAJd0Q0VWDtjSK5O89LYTNnLxKfD8U=";
   };
 
   build-system = [ setuptools ];
