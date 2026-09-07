From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-bamboo: 1.0.10 -> 1.0.11
Date: Mon, 07 Sep 2026 01:35:05 +0000
Message-ID: <560739.patch.8b714af6bbff@nixpkgs.nixlore.dev>
In-Reply-To: <560739@nixpkgs.nixlore.dev>
References: <560739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560739/commits/8b714af6bbff77d35b219c8c303ca94c5f5ce44d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-bamboo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-bamboo/package.nix b/pkgs/by-name/fc/fcitx5-bamboo/package.nix
index aa3a35d40c8f..9b6f1331de55 100644
--- a/pkgs/by-name/fc/fcitx5-bamboo/package.nix
+++ b/pkgs/by-name/fc/fcitx5-bamboo/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-bamboo";
-  version = "1.0.10";
+  version = "1.0.11";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "fcitx5-bamboo";
     rev = finalAttrs.version;
-    hash = "sha256-BaN/KrKIC3roNq4mkWfq8uq0w+G+ehrl/jEl0DJ6RC0=";
+    hash = "sha256-/gfnHSKlNQ0fl8wnn2iFQ1LYIwPP97YNdAasLbY/ovI=";
     fetchSubmodules = true;
   };
 
