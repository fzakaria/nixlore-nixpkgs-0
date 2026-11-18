From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yle-dl: 20261002 -> 20261106
Date: Wed, 18 Nov 2026 16:43:46 +0000
Message-ID: <589989.patch.a95f010f10b3@nixpkgs.nixlore.dev>
In-Reply-To: <589989@nixpkgs.nixlore.dev>
References: <589989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589989/commits/a95f010f10b3cc71c448b7e5f2cc960c2b85d4c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yl/yle-dl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yl/yle-dl/package.nix b/pkgs/by-name/yl/yle-dl/package.nix
index 9288a4e41b61..6205c0d561b0 100644
--- a/pkgs/by-name/yl/yle-dl/package.nix
+++ b/pkgs/by-name/yl/yle-dl/package.nix
@@ -8,13 +8,13 @@
 }:
 
 let
-  version = "20261002";
+  version = "20261106";
 
   src = fetchFromGitHub {
     owner = "aajanki";
     repo = "yle-dl";
     tag = "releases/${version}";
-    hash = "sha256-1dbj7SEqiwmc52Y3xmyoeOshVUOB33xD/7wQHsfpmX8=";
+    hash = "sha256-P3LI4rhk8LbimqycC+xEF7GuUY5C3qlhcs6xDZkZrU0=";
   };
 in
 python3Packages.buildPythonApplication {
