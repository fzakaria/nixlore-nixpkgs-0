From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghgrab: 2.3.0 -> 2.3.1
Date: Mon, 09 Nov 2026 20:30:42 +0000
Message-ID: <585677.patch.c231f68c4a87@nixpkgs.nixlore.dev>
In-Reply-To: <585677@nixpkgs.nixlore.dev>
References: <585677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585677/commits/c231f68c4a87292802c74fda9a0ec2002edf6c00
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8fe679f8c010a95cd05f3d40e580c324a32b7ec)
---
 pkgs/by-name/gh/ghgrab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghgrab/package.nix b/pkgs/by-name/gh/ghgrab/package.nix
index 54309fd296f7..82b691dae602 100644
--- a/pkgs/by-name/gh/ghgrab/package.nix
+++ b/pkgs/by-name/gh/ghgrab/package.nix
@@ -8,16 +8,16 @@
 # note: upstream has a flake
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ghgrab";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "abhixdd";
     repo = "ghgrab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gXpexrfKgEVnFUE0yrYxFCUlyCe2Im4M31Rjnjx9K70=";
+    hash = "sha256-/WbnpCoyu7oPTrbPro8DHFwZwT6/9tQNgKXeDpmSyEI=";
   };
 
-  cargoHash = "sha256-g/P/p0xdp4iMju9AG4Rc188bfP/s1+wl6whmVnXeqy4=";
+  cargoHash = "sha256-3ELTmS1kyYvq8bf8sKBDucYQOX20YN5y3hH635W0pCs=";
 
   doInstallCheck = true;
   versionCheckProgramArg = "--version";
