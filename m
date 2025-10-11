From: "Sander Mirck" <sandermirck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdtoolkit: 4.3.4 -> 4.5.0
Date: Sat, 11 Oct 2025 19:11:57 +0000
Message-ID: <451091.patch.151a2a60e7b6@nixpkgs.nixlore.dev>
In-Reply-To: <451091@nixpkgs.nixlore.dev>
References: <451091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451091/commits/151a2a60e7b691541ca76f2151ef40bb79004231
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdtoolkit_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdtoolkit_4/package.nix b/pkgs/by-name/gd/gdtoolkit_4/package.nix
index 049a5c7956d1..575ac5e55647 100644
--- a/pkgs/by-name/gd/gdtoolkit_4/package.nix
+++ b/pkgs/by-name/gd/gdtoolkit_4/package.nix
@@ -27,14 +27,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "gdtoolkit";
-  version = "4.3.4";
+  version = "4.5.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Scony";
     repo = "godot-gdscript-toolkit";
     tag = version;
-    hash = "sha256-D67iwGGF3CrdAi/XKGVkusZlFCsMPIKdVpKDwcVQMrI=";
+    hash = "sha256-Jam7Txm+Fq5zEkJZMmbWW5Ok4ThsPyi6NIeawQot0RE=";
   };
 
   disabled = python.pythonOlder "3.7";
