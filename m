From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-recoveryservicesbackup: 11.1.0 -> 11.2.0
Date: Sun, 01 Nov 2026 07:52:06 +0000
Message-ID: <581669.patch.f2fdd0516787@nixpkgs.nixlore.dev>
In-Reply-To: <581669@nixpkgs.nixlore.dev>
References: <581669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581669/commits/f2fdd051678726f47d22d91a84b0bf405e917502
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-recoveryservicesbackup/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup/default.nix b/pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup/default.nix
index 9ca2d9eca5cb..61119fa560d1 100644
--- a/pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-recoveryservicesbackup/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-recoveryservicesbackup";
-  version = "11.1.0";
+  version = "11.2.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_recoveryservicesbackup";
     inherit (finalAttrs) version;
-    hash = "sha256-t7SrF0boqSC4DB8Sp+gG3BPwulz341fHtFfFYm/ibeQ=";
+    hash = "sha256-yb3fqY2oKrbYeYzigRKyl/6tIS8j/rhy9MPfYdXkdOo=";
   };
 
   build-system = [ setuptools ];
