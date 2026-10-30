From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] python3Packages.python-zunclient: 5.4.0 -> 5.5.0
Date: Fri, 30 Oct 2026 11:21:37 +0000
Message-ID: <580938.patch.aeac9cbd6467@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/aeac9cbd64674105c176f8ae311b8fbf1c291976
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-zunclient/compare/5.4.0...5.5.0
---
 pkgs/development/python-modules/python-zunclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-zunclient/default.nix b/pkgs/development/python-modules/python-zunclient/default.nix
index a5c464664fd2..324289a20cb3 100644
--- a/pkgs/development/python-modules/python-zunclient/default.nix
+++ b/pkgs/development/python-modules/python-zunclient/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-zunclient";
-  version = "5.4.0";
+  version = "5.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-zunclient";
     tag = finalAttrs.version;
-    hash = "sha256-Ps4V05obkbiy4dbPBOff3WQ1d502Ie303jAmtatNOdc=";
+    hash = "sha256-UoTaRdW6y/+RQiQxY+HRcIT4MThx7UvX1aNMGJSk6z4=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)
