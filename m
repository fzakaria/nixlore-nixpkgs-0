From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sismic: 1.6.10 -> 1.6.11
Date: Sun, 02 Nov 2025 00:03:55 +0000
Message-ID: <457673.patch.49617e4b955b@nixpkgs.nixlore.dev>
In-Reply-To: <457673@nixpkgs.nixlore.dev>
References: <457673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457673/commits/49617e4b955bbbbfd19f277aa315892c21b333e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sismic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sismic/default.nix b/pkgs/development/python-modules/sismic/default.nix
index 7dc0507c98ce..12417193fbbf 100644
--- a/pkgs/development/python-modules/sismic/default.nix
+++ b/pkgs/development/python-modules/sismic/default.nix
@@ -11,7 +11,7 @@
 }:
 
 let
-  version = "1.6.10";
+  version = "1.6.11";
 in
 buildPythonPackage rec {
   pname = "sismic";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "AlexandreDecan";
     repo = "sismic";
     tag = version;
-    hash = "sha256-FUjOn2b4nhHf2DfYbY+wsRMaVEG90nPgLlNbNTiq3fQ=";
+    hash = "sha256-MD8SN3xPY1YtonogVasZZoHLADm1GU5AARSFY7ZwVPU=";
   };
 
   pythonRelaxDeps = [ "behave" ];
