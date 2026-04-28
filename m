From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pixel-font-knife: 0.0.21 -> 0.0.25
Date: Tue, 28 Apr 2026 04:18:45 +0000
Message-ID: <514309.patch.7cd42bb8fac5@nixpkgs.nixlore.dev>
In-Reply-To: <514309@nixpkgs.nixlore.dev>
References: <514309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514309/commits/7cd42bb8fac5581db266b00cd61f9c1073b50dd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pixel-font-knife/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pixel-font-knife/default.nix b/pkgs/development/python-modules/pixel-font-knife/default.nix
index 73ba66f0738c..fd5bf50d0009 100644
--- a/pkgs/development/python-modules/pixel-font-knife/default.nix
+++ b/pkgs/development/python-modules/pixel-font-knife/default.nix
@@ -6,14 +6,13 @@
   pytestCheckHook,
   nix-update-script,
   uv-build,
-  pypng,
   unidata-blocks,
   pyyaml,
 }:
 
 buildPythonPackage rec {
   pname = "pixel-font-knife";
-  version = "0.0.21";
+  version = "0.0.25";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -22,13 +21,12 @@ buildPythonPackage rec {
     owner = "TakWolf";
     repo = "pixel-font-knife";
     tag = version;
-    hash = "sha256-f4jaLEPXl8oo1olWBeymMn5a8Tyl07h1TW4pZ5OItZU=";
+    hash = "sha256-KQN4FQf6PsNi+NQW0BOD4tuK4G5LkUgP6Cr2drUpLO0=";
   };
 
   build-system = [ uv-build ];
 
   dependencies = [
-    pypng
     unidata-blocks
     pyyaml
   ];
