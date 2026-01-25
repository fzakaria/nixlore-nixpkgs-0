From: "Hugh Mandalidis" <mandalidis.hugh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] contour: remove unused pcre dependency
Date: Sun, 25 Jan 2026 02:57:13 +0000
Message-ID: <483543.patch.0759022f0a13@nixpkgs.nixlore.dev>
In-Reply-To: <483543@nixpkgs.nixlore.dev>
References: <483543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483543/commits/0759022f0a13497bf3238fb963c56ea8044786a0
X-GitHub-Login: ThanePatrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/contour/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index df7d41f4883b..7150bf309d27 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -11,7 +11,6 @@
   libutempter,
   termbench-pro,
   qt6,
-  pcre,
   boost,
   catch2_3,
   fmt,
@@ -65,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     termbench-pro
     qt6.qtmultimedia
     qt6.qt5compat
-    pcre
     boost
     catch2_3
     fmt
