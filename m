From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] gnome-secrets: 12.0 -> 12.3
Date: Sun, 29 Mar 2026 10:56:44 +0000
Message-ID: <504662.patch.86807033890d@nixpkgs.nixlore.dev>
In-Reply-To: <504662@nixpkgs.nixlore.dev>
References: <504662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504662/commits/86807033890dc7e4f48a1aa643b00763d4d4ab06
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1c8a65c0304d83d3914451d44ec764f4713c3dc)
---
 pkgs/by-name/gn/gnome-secrets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-secrets/package.nix b/pkgs/by-name/gn/gnome-secrets/package.nix
index 31406b14275b..359a21e6dcbe 100644
--- a/pkgs/by-name/gn/gnome-secrets/package.nix
+++ b/pkgs/by-name/gn/gnome-secrets/package.nix
@@ -23,7 +23,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gnome-secrets";
-  version = "12.0";
+  version = "12.3";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -31,7 +31,7 @@ python3Packages.buildPythonApplication rec {
     owner = "World";
     repo = "secrets";
     tag = version;
-    hash = "sha256-U+ez/rhaXROcLdXhFY992YzIRBCkR05hxkAYbWIpa/A=";
+    hash = "sha256-ypkzswfX/qdVtMja2oky8Gein2BO1gzDvjbtcd3Javc=";
   };
 
   postPatch = ''
