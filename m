From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drum-machine: 1.4.0 -> 1.5.0
Date: Mon, 27 Oct 2025 08:14:43 +0000
Message-ID: <456120.patch.1b55ceb3860f@nixpkgs.nixlore.dev>
In-Reply-To: <456120@nixpkgs.nixlore.dev>
References: <456120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456120/commits/1b55ceb3860f2d1eeaa3598c04fd1b123dfb5d8f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Revisto/drum-machine/compare/v1.4.0...v1.5.0
---
 pkgs/by-name/dr/drum-machine/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drum-machine/package.nix b/pkgs/by-name/dr/drum-machine/package.nix
index f64784a6b9be..395dfdea4b98 100644
--- a/pkgs/by-name/dr/drum-machine/package.nix
+++ b/pkgs/by-name/dr/drum-machine/package.nix
@@ -17,14 +17,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "drum-machine";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Revisto";
     repo = "drum-machine";
     tag = "v${version}";
-    hash = "sha256-5NzbjPzmrsF/xKLBwQ4MDPxz6OjBHioO7vcLMzMhidA=";
+    hash = "sha256-F3h3BxLNkJq0jpfNOGcTbckpc8CksyA3Bc8GNKviB+I=";
   };
 
   strictDeps = true;
@@ -45,6 +45,7 @@ python3Packages.buildPythonApplication rec {
 
   dependencies = with python3Packages; [
     mido
+    numpy
     pygame
     pygobject3
   ];
