From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.contourpy: 1.3.3 -> 1.4.0
Date: Tue, 17 Nov 2026 09:42:44 +0000
Message-ID: <589427.patch.6660b75caae6@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/6660b75caae61e1c5005d515ab44a3268f30d32e
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/contourpy/contourpy/releases/tag/v1.4.0
---
 pkgs/development/python-modules/contourpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/contourpy/default.nix b/pkgs/development/python-modules/contourpy/default.nix
index 4a97fa41a0cb..0753cb4c5da2 100644
--- a/pkgs/development/python-modules/contourpy/default.nix
+++ b/pkgs/development/python-modules/contourpy/default.nix
@@ -31,14 +31,14 @@
 let
   contourpy = buildPythonPackage rec {
     pname = "contourpy";
-    version = "1.3.3";
+    version = "1.4.0";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "contourpy";
       repo = "contourpy";
       tag = "v${version}";
-      hash = "sha256-/tE+F1wH7YkqfgenXwtcfkjxUR5FwfgoS4NYC6n+/2M=";
+      hash = "sha256-VoSKbXjoC+DMAwQugrFXBITN+2dsXj5NdUKvAVtcemg=";
     };
 
     # prevent unnecessary references to the build python when cross compiling
