From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] eartag: 1.0.2 -> 1.0.3
Date: Sat, 29 Aug 2026 16:22:09 +0000
Message-ID: <557740.patch.afac496a22be@nixpkgs.nixlore.dev>
In-Reply-To: <557740@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740/commits/afac496a22be597fb4e59825b1f4bf33e16a60a7
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/World/eartag/-/releases/1.0.3

diff: https://gitlab.gnome.org/World/eartag/-/compare/1.0.2...1.0.3
---
 pkgs/by-name/ea/eartag/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ea/eartag/package.nix b/pkgs/by-name/ea/eartag/package.nix
index 08a45160dd8a..653f50e8b0b5 100644
--- a/pkgs/by-name/ea/eartag/package.nix
+++ b/pkgs/by-name/ea/eartag/package.nix
@@ -22,7 +22,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "eartag";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "eartag";
     tag = finalAttrs.version;
-    hash = "sha256-Iwfk0SqxYF2bzkKZNqGonJh8MQ2c+K1wN0o4GECR/Rw=";
+    hash = "sha256-XyVKqkeaxy8bhrN6AhbnJpUSYETbY4DGHU7s2O71Wpc=";
   };
 
   postPatch = ''
