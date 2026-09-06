From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sofar-modbus: 0.5.0 -> 0.9.1
Date: Sun, 06 Sep 2026 00:53:36 +0000
Message-ID: <560374.patch.1a4a91bb610f@nixpkgs.nixlore.dev>
In-Reply-To: <560374@nixpkgs.nixlore.dev>
References: <560374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560374/commits/1a4a91bb610fb45b5e919a782dcdf680e6707323
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sofar-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sofar-modbus/default.nix b/pkgs/development/python-modules/sofar-modbus/default.nix
index 8b64ece285f4..b94c5a0d6c1d 100644
--- a/pkgs/development/python-modules/sofar-modbus/default.nix
+++ b/pkgs/development/python-modules/sofar-modbus/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sofar-modbus";
-  version = "0.5.0";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darkrain-nl";
     repo = "sofar-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-rigrnxn/eHu98S0RHDdJXs7zx5RovCpQnsvqUCkY0yo=";
+    hash = "sha256-Ej5A5mUoOKwIdHP87cnfAQTjUo5sRDDkRtbn2vPFp1A=";
   };
 
   nativeBuildInputs = [
