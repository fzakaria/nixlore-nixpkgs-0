From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.modbus-connection: 4.12.4 -> 4.12.7
Date: Sat, 07 Nov 2026 22:07:57 +0000
Message-ID: <584715.patch.7a6f31fb1f72@nixpkgs.nixlore.dev>
In-Reply-To: <584715@nixpkgs.nixlore.dev>
References: <584715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584715/commits/7a6f31fb1f727c1d1e52c3169c01eae4ef392f84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/modbus-connection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/modbus-connection/default.nix b/pkgs/development/python-modules/modbus-connection/default.nix
index fa258e007f8c..674b3d44f307 100644
--- a/pkgs/development/python-modules/modbus-connection/default.nix
+++ b/pkgs/development/python-modules/modbus-connection/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "modbus-connection";
-  version = "4.12.4";
+  version = "4.12.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "modbus-connection";
     tag = finalAttrs.version;
-    hash = "sha256-CeZKkAsQv0WrJGNBFS6mZTVCmtx6ldvCwWC1sT+i4F4=";
+    hash = "sha256-J/E5r9dQuHzW9gumemyPyyaLBDghftYRuxGNVFJ7aqA=";
   };
 
   nativeBuildInputs = [
