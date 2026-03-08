From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.beets: 2.7.0 -> 2.7.1
Date: Sun, 08 Mar 2026 00:40:48 +0000
Message-ID: <497752.patch.d9e03125310f@nixpkgs.nixlore.dev>
In-Reply-To: <497752@nixpkgs.nixlore.dev>
References: <497752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497752/commits/d9e03125310ff5bc6602b99b85d1e8cce730a928
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/beetbox/beets/compare/v2.7.0...v2.7.1
---
 pkgs/development/python-modules/beets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 3844f508c6f7..947f51b46fb7 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -113,12 +113,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "beets";
-  version = "2.7.0";
+  version = "2.7.1";
   src = fetchFromGitHub {
     owner = "beetbox";
     repo = "beets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WqgzrppYJtoV0vmwHSwVpVlu5z+LROcsBXBIV3oAn48=";
+    hash = "sha256-QG/UGOeTG/2jIcqB2PxYuqTr3hkO5SrN9YakFgT7RvM=";
   };
   pyproject = true;
   # Waiting for https://github.com/beetbox/beets/pull/6267
