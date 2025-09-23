From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/99] octodns: 1.11.0 -> 1.13.0
Date: Tue, 23 Sep 2025 10:23:20 +0000
Message-ID: <445493.patch.7267f3d4ecc8@nixpkgs.nixlore.dev>
In-Reply-To: <445493@nixpkgs.nixlore.dev>
References: <445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445493/commits/7267f3d4ecc87c5322aca13a3eada556e0ac60e5
X-GitHub-Login: edejong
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
