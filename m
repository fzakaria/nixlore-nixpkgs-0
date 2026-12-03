From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.python-homewizard-energy: 10.2.0 -> 10.4.1
Date: Thu, 03 Dec 2026 01:25:43 +0000
Message-ID: <596878.patch.bd3407c07e10@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/bd3407c07e102661508d1c924ffc0da8527f383a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/homewizard/python-homewizard-energy/compare/v10.2.0...v10.4.1

Changelog: https://github.com/homewizard/python-homewizard-energy/releases/tag/v10.4.1
---
 .../python-modules/python-homewizard-energy/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-homewizard-energy/default.nix b/pkgs/development/python-modules/python-homewizard-energy/default.nix
index 245f590044e8..4a1695ce2357 100644
--- a/pkgs/development/python-modules/python-homewizard-energy/default.nix
+++ b/pkgs/development/python-modules/python-homewizard-energy/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-homewizard-energy";
-  version = "10.2.0";
+  version = "10.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "homewizard";
     repo = "python-homewizard-energy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d81Jjm/ykmqzFR67xaiwFAWuixrNIwm7jNMpA2rg90s=";
+    hash = "sha256-APk8iqyIqzzi28BvB41cHWqx7sDYLbx5/UR5+Q+735Q=";
   };
 
   postPatch = ''
