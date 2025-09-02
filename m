From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eve: 2.2.1 -> 2.2.3
Date: Tue, 02 Sep 2025 15:38:42 +0000
Message-ID: <439602.patch.3c4bd52c00b2@nixpkgs.nixlore.dev>
In-Reply-To: <439602@nixpkgs.nixlore.dev>
References: <439602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439602/commits/3c4bd52c00b2e99c520b983a7802ca8d88a2cad5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eve/default.nix b/pkgs/development/python-modules/eve/default.nix
index 37b564a000bb..87b76bc6a068 100644
--- a/pkgs/development/python-modules/eve/default.nix
+++ b/pkgs/development/python-modules/eve/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "eve";
-  version = "2.2.1";
+  version = "2.2.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "pyeve";
     repo = "eve";
     tag = "v${version}";
-    hash = "sha256-TZeRvuJflht36PvctkfuQL1hMPqjtWDUxqk06DRFfyM=";
+    hash = "sha256-SnypLhUGAw3e0KQ2CjP6NHTIypMJdN18zzzYAG14m7Y=";
   };
 
   pythonRelaxDeps = [ "events" ];
