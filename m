From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.velbus-aio: 2026.4.1 -> 2026.7.25
Date: Sat, 01 Aug 2026 21:05:39 +0000
Message-ID: <548215.patch.2cf5e6299928@nixpkgs.nixlore.dev>
In-Reply-To: <548215@nixpkgs.nixlore.dev>
References: <548215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548215/commits/2cf5e62999288257fe1f7293551db1ad81aa0f83
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Cereal2nd/velbus-aio/releases/tag/2026.7.25
---
 pkgs/development/python-modules/velbus-aio/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
index 71855f7edd6b..42fbdc797357 100644
--- a/pkgs/development/python-modules/velbus-aio/default.nix
+++ b/pkgs/development/python-modules/velbus-aio/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aiofile,
+  anyio,
   backoff,
   beautifulsoup4,
   buildPythonPackage,
@@ -15,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "velbus-aio";
-  version = "2026.4.1";
+  version = "2026.7.25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Cereal2nd";
     repo = "velbus-aio";
     tag = finalAttrs.version;
-    hash = "sha256-l77L2JI2jXw+cQw/yO1LvyWBxvUF0IBctM5V02BGtO8=";
+    hash = "sha256-KCc2jhwk0YNGpyUf2hDv4iaHzRBuFTfXLQJv78MkA5Q=";
     fetchSubmodules = true;
   };
 
@@ -30,6 +31,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     aiofile
+    anyio
     backoff
     beautifulsoup4
     lxml
