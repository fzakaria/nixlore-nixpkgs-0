From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-appcontainers: fix typo
Date: Thu, 05 Feb 2026 04:30:18 +0000
Message-ID: <487121.patch.82c4495f32ed@nixpkgs.nixlore.dev>
In-Reply-To: <487121@nixpkgs.nixlore.dev>
References: <487121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487121/commits/82c4495f32ed34dcf4bd5718bd0f5c60cda6eea1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-appcontainers/default.nix        | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix b/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix
index 360bd6c2bcc2..87bf04916d1b 100644
--- a/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix
@@ -11,8 +11,7 @@
 buildPythonPackage rec {
   pname = "azure-mgmt-appcontainers";
   version = "3.2.0";
-  format = "setuptools";
-  pyroject = true;
+  pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_appcontainers";
