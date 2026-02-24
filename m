From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alpine: 2.26 -> 2.29.9
Date: Tue, 24 Feb 2026 04:35:43 +0000
Message-ID: <493558.patch.7cc1026d5bc0@nixpkgs.nixlore.dev>
In-Reply-To: <493558@nixpkgs.nixlore.dev>
References: <493558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493558/commits/7cc1026d5bc0ec956a1f6b93bbf7917265483187
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alpine/package.nix b/pkgs/by-name/al/alpine/package.nix
index a5f7050a5ea1..aed6da79df56 100644
--- a/pkgs/by-name/al/alpine/package.nix
+++ b/pkgs/by-name/al/alpine/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "alpine";
-  version = "2.26";
+  version = "2.29.9";
 
   src = fetchgit {
     url = "https://repo.or.cz/alpine.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cJyUBatQBjD6RG+jesJ0JRhWghPRBACc/HQl+2aCTd0=";
+    hash = "sha256-uAPQlF2IQPSZ0QoK9bwh6RBGsb1X0ktP1eVhs3RO44I=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
