From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aerosmart-modbus: 0.3.5 -> 0.3.8
Date: Fri, 27 Nov 2026 23:45:02 +0000
Message-ID: <594393.patch.06b7c40b10f5@nixpkgs.nixlore.dev>
In-Reply-To: <594393@nixpkgs.nixlore.dev>
References: <594393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594393/commits/06b7c40b10f56f5dbf0411bbda21091618df61cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aerosmart-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aerosmart-modbus/default.nix b/pkgs/development/python-modules/aerosmart-modbus/default.nix
index 4f1be8e5956d..1b444c0f8eb7 100644
--- a/pkgs/development/python-modules/aerosmart-modbus/default.nix
+++ b/pkgs/development/python-modules/aerosmart-modbus/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aerosmart-modbus";
-  version = "0.3.5";
+  version = "0.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kayloehmann";
     repo = "aerosmart-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-LSBkEnH22llPmUO7UNrAFdoLDNmivneRd1SpvfQAFzU=";
+    hash = "sha256-r6GDzCuxA8DXIXcoUvg1qKIKcdJ7nCbTpLwZgbr2mx8=";
   };
 
   nativeBuildInputs = [
