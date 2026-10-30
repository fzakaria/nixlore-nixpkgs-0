From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] python3Packages.python-novaclient: 18.12.0 -> 18.13.1
Date: Fri, 30 Oct 2026 11:21:32 +0000
Message-ID: <580938.patch.9226e2abfbde@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/9226e2abfbde789d087bf93c94ea01a99f67e02c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-novaclient/compare/18.12.0...18.13.1
---
 pkgs/development/python-modules/python-novaclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-novaclient/default.nix b/pkgs/development/python-modules/python-novaclient/default.nix
index 8ccc43b6825f..cc50c2f56bf8 100644
--- a/pkgs/development/python-modules/python-novaclient/default.nix
+++ b/pkgs/development/python-modules/python-novaclient/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-novaclient";
-  version = "18.12.0";
+  version = "18.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-novaclient";
     tag = finalAttrs.version;
-    hash = "sha256-ZVJXGGceY7tnD/rkMkZjn5zifATeLYRGEVI2iLKERJ8=";
+    hash = "sha256-ZrhXLiQTd+rMTHlbqdCOtALSRq2nnpYJmGd6zb5pKNY=";
   };
 
   patches = [
