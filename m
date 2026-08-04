From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/72] alpine: 2.29.9 -> 2.29.99
Date: Tue, 04 Aug 2026 04:12:48 +0000
Message-ID: <549021.patch.2dae572f5291@nixpkgs.nixlore.dev>
In-Reply-To: <549021@nixpkgs.nixlore.dev>
References: <549021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549021/commits/2dae572f529125e4cca9bc0c0d784685cff21b47
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alpine/package.nix b/pkgs/by-name/al/alpine/package.nix
index aed6da79df56..50eb784ba0e6 100644
--- a/pkgs/by-name/al/alpine/package.nix
+++ b/pkgs/by-name/al/alpine/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "alpine";
-  version = "2.29.9";
+  version = "2.29.99";
 
   src = fetchgit {
     url = "https://repo.or.cz/alpine.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uAPQlF2IQPSZ0QoK9bwh6RBGsb1X0ktP1eVhs3RO44I=";
+    hash = "sha256-h/6HSqEmMZAjVtDJ+9MqM1WYBalthl0mfsC1/f4OmOw=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
