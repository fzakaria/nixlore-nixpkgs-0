From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns: 1.11.0 -> 1.13.0
Date: Sat, 23 Aug 2025 20:12:25 +0000
Message-ID: <436280.patch.20c4d17502f9@nixpkgs.nixlore.dev>
In-Reply-To: <436280@nixpkgs.nixlore.dev>
References: <436280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436280/commits/20c4d17502f90be14398a388528bc4bd8eb2a486
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/package.nix b/pkgs/by-name/oc/octodns/package.nix
index 5b6aa4ecdea1..35b2285ef9ef 100644
--- a/pkgs/by-name/oc/octodns/package.nix
+++ b/pkgs/by-name/oc/octodns/package.nix
@@ -19,7 +19,7 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "octodns";
-  version = "1.11.0";
+  version = "1.13.0";
   pyproject = true;
 
   disabled = python.pythonOlder "3.9";
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication rec {
     owner = "octodns";
     repo = "octodns";
     tag = "v${version}";
-    hash = "sha256-zCEfg6AAyclDBzSVQiGrE8Ol/9C7STq0VChepBt73GQ=";
+    hash = "sha256-a7vi7if3IbZqyFs/ZwhlN+Byv+SBQaUWk2B7rOPnPCs=";
   };
 
   build-system = with python3Packages; [
