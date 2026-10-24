From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.chirpstack-api: 4.19.2 -> 4.20.0
Date: Sat, 24 Oct 2026 16:47:11 +0000
Message-ID: <578380.patch.6ffbc26c9034@nixpkgs.nixlore.dev>
In-Reply-To: <578380@nixpkgs.nixlore.dev>
References: <578380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578380/commits/6ffbc26c90348e0a9ece122776cf178cbc3237e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chirpstack/chirpstack/compare/v4.19.2...v4.20.0
---
 pkgs/development/python-modules/chirpstack-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chirpstack-api/default.nix b/pkgs/development/python-modules/chirpstack-api/default.nix
index a799fa3f584c..35629fb08b70 100644
--- a/pkgs/development/python-modules/chirpstack-api/default.nix
+++ b/pkgs/development/python-modules/chirpstack-api/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "chirpstack-api";
-  version = "4.19.2";
+  version = "4.20.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "chirpstack";
     repo = "chirpstack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8fRvGxUOZzqK55lvD8mK3GXT+BQrMbLXnrqLiJiX7g0=";
+    hash = "sha256-be2RT+lQvZc0+GbihpLwPgMXb4qOF+xWQ45tuvul0Rg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/api/python/src";
