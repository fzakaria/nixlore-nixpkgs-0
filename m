From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supertux: 0.7.0 -> 0.7.0.1
Date: Wed, 02 Dec 2026 11:59:43 +0000
Message-ID: <596572.patch.a9b204ffe6e3@nixpkgs.nixlore.dev>
In-Reply-To: <596572@nixpkgs.nixlore.dev>
References: <596572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596572/commits/a9b204ffe6e3fe739852326dccbfb6cd870ba10c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supertux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/supertux/package.nix b/pkgs/by-name/su/supertux/package.nix
index 57db6eef0b59..7c31d09988c8 100644
--- a/pkgs/by-name/su/supertux/package.nix
+++ b/pkgs/by-name/su/supertux/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "supertux";
-  version = "0.7.0";
+  version = "0.7.0.1";
 
   src = fetchurl {
     url = "https://github.com/SuperTux/supertux/releases/download/v${finalAttrs.version}/SuperTux-v${finalAttrs.version}-Source.tar.gz";
-    hash = "sha256-MvxbmbmZTtWOWDQdbyHekldks4ElbhCFkRNt5TvDHaU=";
+    hash = "sha256-w6OBO8V7gmeWDk/MM6/l9ctGir4qKI/ljaTyiNDXRCw=";
   };
 
   nativeBuildInputs = [
