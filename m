From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.impacket: 0.13.0 -> 0.13.1
Date: Tue, 19 May 2026 20:52:16 +0000
Message-ID: <522062.patch.0fff69071cc2@nixpkgs.nixlore.dev>
In-Reply-To: <522062@nixpkgs.nixlore.dev>
References: <522062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522062/commits/0fff69071cc2ab6c0acd277f3994b055401c583b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fortra/impacket/releases/tag/impacket_0_13_1
---
 pkgs/development/python-modules/impacket/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/impacket/default.nix b/pkgs/development/python-modules/impacket/default.nix
index 4aca3c0794f0..6b732b46d86b 100644
--- a/pkgs/development/python-modules/impacket/default.nix
+++ b/pkgs/development/python-modules/impacket/default.nix
@@ -37,12 +37,12 @@ let
 in
 buildPythonPackage rec {
   pname = "impacket";
-  version = "0.13.0";
+  version = "0.13.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0JpSvvxU24IDM2BWfetwxIoIGBPQiiIhstGiWc1+Tjo=";
+    hash = "sha256-7ZHIAra+/2VGr9ImKUK8GhiLRnH7kex1HUah1m0ows8=";
   };
 
   pythonRelaxDeps = [ "pyopenssl" ];
