From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eve: 2.2.0 -> 2.2.1
Date: Fri, 22 Aug 2025 20:11:19 +0000
Message-ID: <435968.patch.28dc7132f648@nixpkgs.nixlore.dev>
In-Reply-To: <435968@nixpkgs.nixlore.dev>
References: <435968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435968/commits/28dc7132f648f90436a6532d0775ff95343a06bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eve/default.nix b/pkgs/development/python-modules/eve/default.nix
index 07e768909f2f..37b564a000bb 100644
--- a/pkgs/development/python-modules/eve/default.nix
+++ b/pkgs/development/python-modules/eve/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "eve";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "pyeve";
     repo = "eve";
     tag = "v${version}";
-    hash = "sha256-BLDuJLAN6ieaD7vBPV6AwlpPqbAyb+LzEp9AfCHveSY=";
+    hash = "sha256-TZeRvuJflht36PvctkfuQL1hMPqjtWDUxqk06DRFfyM=";
   };
 
   pythonRelaxDeps = [ "events" ];
