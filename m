From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.bluetti-modbus: 0.52.0 -> 0.79.0
Date: Thu, 03 Dec 2026 01:24:45 +0000
Message-ID: <596878.patch.ae8c58b35837@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/ae8c58b35837115c57153ce438fd99f1d2215849
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bluetti-community/bluetti-modbus/compare/0.52.0...0.79.0

Changelog: https://github.com/bluetti-community/bluetti-modbus/releases/tag/0.79.0
---
 pkgs/development/python-modules/bluetti-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bluetti-modbus/default.nix b/pkgs/development/python-modules/bluetti-modbus/default.nix
index 98c453763966..8251add97c8f 100644
--- a/pkgs/development/python-modules/bluetti-modbus/default.nix
+++ b/pkgs/development/python-modules/bluetti-modbus/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bluetti-modbus";
-  version = "0.52.0";
+  version = "0.79.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bluetti-community";
     repo = "bluetti-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-A8A9LsqFcVRav1ANXVDuaOB0R15vn+ADexR+cwuTt2c=";
+    hash = "sha256-rvIpSsGhYUBcAFgGfJvuscLzI5w/dERTcDecDGVgEMY=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
