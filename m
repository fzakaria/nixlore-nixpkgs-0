From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] python3Packages.python-barbicanclient: 7.3.0 -> 7.6.0
Date: Fri, 30 Oct 2026 11:21:26 +0000
Message-ID: <580938.patch.4dfe2e24a356@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/4dfe2e24a35607ad82224a780cdb8c451d4b3745
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-barbicanclient/compare/7.3.0...7.6.0
---
 .../python-modules/python-barbicanclient/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-barbicanclient/default.nix b/pkgs/development/python-modules/python-barbicanclient/default.nix
index 027262724822..847fcd6d365d 100644
--- a/pkgs/development/python-modules/python-barbicanclient/default.nix
+++ b/pkgs/development/python-modules/python-barbicanclient/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-barbicanclient";
-  version = "7.3.0";
+  version = "7.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-barbicanclient";
     tag = finalAttrs.version;
-    hash = "sha256-SFAldyA/M0rkKb2o6ePp+9ITWrUszyTz5jvCnUadufo=";
+    hash = "sha256-hRzzByFJxYbFxGtP/0/Rko/zgGtgXzyIS6dny+ZaTMQ=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)
