From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixoscope: 0-unstable-2026-03-05 -> 0-unstable-2026-03-09
Date: Tue, 10 Mar 2026 08:29:15 +0000
Message-ID: <498483.patch.2680b1941974@nixpkgs.nixlore.dev>
In-Reply-To: <498483@nixpkgs.nixlore.dev>
References: <498483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498483/commits/2680b1941974a7174001c37d21febe15f0fa9cb2
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixoscope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixoscope/package.nix b/pkgs/by-name/ni/nixoscope/package.nix
index 4280080b4540..82bd635678ab 100644
--- a/pkgs/by-name/ni/nixoscope/package.nix
+++ b/pkgs/by-name/ni/nixoscope/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonPackage {
   pname = "nixoscope";
-  version = "0-unstable-2026-03-05";
+  version = "0-unstable-2026-03-09";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "giomf";
     repo = "nixoscope";
-    rev = "71de2ff0b4c9376db759a05ad58ace87d2b52ccb";
-    hash = "sha256-5yNGtEWlSAfJcy4X8C3dHQ+4Xaawi6aX20C82bfZxG4=";
+    rev = "cd55aeb660deb823b17e6946e417fa14d966f8f7";
+    hash = "sha256-cyEzO2UJaCWfecWZAVke2u/1guUO6Hl+YAbVL9pSgqU=";
   };
 
   build-system = with python3Packages; [
