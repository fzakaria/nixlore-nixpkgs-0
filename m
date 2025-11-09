From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numad: 0.5-unstable-2023-09-06 -> 0.5-unstable-2025-11-04
Date: Sun, 09 Nov 2025 18:28:16 +0000
Message-ID: <460109.patch.e5d60eb5e317@nixpkgs.nixlore.dev>
In-Reply-To: <460109@nixpkgs.nixlore.dev>
References: <460109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460109/commits/e5d60eb5e317f2d1a358456f775fc0260980b30a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/numad/package.nix b/pkgs/by-name/nu/numad/package.nix
index f3128b68709d..c7e3f2d2d13d 100644
--- a/pkgs/by-name/nu/numad/package.nix
+++ b/pkgs/by-name/nu/numad/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation {
   pname = "numad";
-  version = "0.5-unstable-2023-09-06";
+  version = "0.5-unstable-2025-11-04";
 
   src = fetchgit {
     url = "https://pagure.io/numad.git";
-    rev = "3399d89305b6560e27e70aff4ad9fb403dedf947";
-    hash = "sha256-USEffVcakaAbilqijJmpro92ujvxbglcXxyBlntMxaI=";
+    rev = "2aa0c3cf7fbc0d7a30d6355c887fedf08b77b88d";
+    hash = "sha256-5KjimzjNMCmCNaoJTWjqTJrNObyb/DatSM8W70jhl0c=";
   };
 
   postPatch = ''
