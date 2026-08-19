From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blowfish-tools: 1.13.1 -> 3.2.0
Date: Wed, 19 Aug 2026 00:39:10 +0000
Message-ID: <554132.patch.95e21a04364c@nixpkgs.nixlore.dev>
In-Reply-To: <554132@nixpkgs.nixlore.dev>
References: <554132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554132/commits/95e21a04364c5491ee485460aa0b4c19aa9476da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blowfish-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blowfish-tools/package.nix b/pkgs/by-name/bl/blowfish-tools/package.nix
index 2d2a556c9cac..5a6cea3a985f 100644
--- a/pkgs/by-name/bl/blowfish-tools/package.nix
+++ b/pkgs/by-name/bl/blowfish-tools/package.nix
@@ -7,18 +7,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "blowfish-tools";
-  version = "1.13.1";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "nunocoracao";
     repo = "blowfish-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QCc/T4SWifVGeN7YpH0YJTZZw+OMC9QapSEmGX5acSQ=";
+    hash = "sha256-bVH+7YhClIpbSgtILgT/qL3ZmQYGRzA1drrb0cAkZmQ=";
   };
 
   dontNpmBuild = true;
 
-  npmDepsHash = "sha256-P6XHXR4QcVCRz5ju36OzCTNxXtW9RYxkfhbp7kJVfoY=";
+  npmDepsHash = "sha256-KFR97H3uTskKkk7rXdn96/R59FJ2aeNeMo/OW8J4JXw=";
 
   postFixup = ''
     wrapProgram $out/bin/blowfish-tools \
