From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sofar-modbus: 0.18.0 -> 0.25.3
Date: Sun, 18 Oct 2026 09:53:07 +0000
Message-ID: <575550.patch.fad99b9681e5@nixpkgs.nixlore.dev>
In-Reply-To: <575550@nixpkgs.nixlore.dev>
References: <575550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575550/commits/fad99b9681e537e14b297c410f8a5b9a9f2407ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sofar-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sofar-modbus/default.nix b/pkgs/development/python-modules/sofar-modbus/default.nix
index 954a7080ea9f..980d707f0836 100644
--- a/pkgs/development/python-modules/sofar-modbus/default.nix
+++ b/pkgs/development/python-modules/sofar-modbus/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sofar-modbus";
-  version = "0.18.0";
+  version = "0.25.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darkrain-nl";
     repo = "sofar-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-Ks8NhghqiXsHwKB+DxZMMFe2ZomVZwpDGX/Avlnf3KE=";
+    hash = "sha256-yd2ZHxVfxbtduMdgIHaj39juA9nA87G4pdRlLTojev8=";
   };
 
   nativeBuildInputs = [
