From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.dm-control: 1.0.41 -> 1.0.43
Date: Wed, 27 May 2026 17:15:40 +0000
Message-ID: <524932.patch.b5ab03f4c5ac@nixpkgs.nixlore.dev>
In-Reply-To: <524932@nixpkgs.nixlore.dev>
References: <524932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524932/commits/b5ab03f4c5ac260aab5c9a13c9faae4479cfdb8d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/dm_control/compare/1.0.41...1.0.43

Changelog: https://github.com/google-deepmind/dm_control/releases/tag/1.0.43
---
 pkgs/development/python-modules/dm-control/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dm-control/default.nix b/pkgs/development/python-modules/dm-control/default.nix
index 44b9ab7d99ba..04f99e7767d1 100644
--- a/pkgs/development/python-modules/dm-control/default.nix
+++ b/pkgs/development/python-modules/dm-control/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dm-control";
-  version = "1.0.41";
+  version = "1.0.43";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "dm_control";
     tag = finalAttrs.version;
-    hash = "sha256-AxyxI9sRF822oNLk/zVUnGVRGSQ3BHCBQJ9HtD8aL/M=";
+    hash = "sha256-6c67sOcKsygtjdn3NOjfK0K3IsZIOZHDMXr5qMp+W5A=";
   };
 
   build-system = [
