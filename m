From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bluetti-modbus: 0.52.0 -> 0.79.0
Date: Wed, 02 Dec 2026 05:23:21 +0000
Message-ID: <596432.patch.8496304296a6@nixpkgs.nixlore.dev>
In-Reply-To: <596432@nixpkgs.nixlore.dev>
References: <596432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596432/commits/8496304296a6fa4a35fcb2484840a7e633045480
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
