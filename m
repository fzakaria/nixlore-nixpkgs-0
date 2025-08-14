From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-unroll: 0-unstable-2024-11-04 -> 0-unstable-2025-08-14
Date: Thu, 14 Aug 2025 17:02:44 +0000
Message-ID: <433740.patch.cd9a56fb13a1@nixpkgs.nixlore.dev>
In-Reply-To: <433740@nixpkgs.nixlore.dev>
References: <433740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433740/commits/cd9a56fb13a1a9625312f1bfb85340c2be9d90af
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-unroll/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-unroll/package.nix b/pkgs/by-name/gi/git-unroll/package.nix
index 9de46d79497b..42595efc14b8 100644
--- a/pkgs/by-name/gi/git-unroll/package.nix
+++ b/pkgs/by-name/gi/git-unroll/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-unroll";
-  version = "0-unstable-2024-11-04";
+  version = "0-unstable-2025-08-14";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "gm6k";
     repo = "git-unroll";
-    rev = "9243bb8a6a9f6875e21a5c64320b66f7fdaf9b3f";
-    hash = "sha256-1MjbB1EVgmU0HlUibrKOkjmxQ8wseocSJENiAqyHcjU=";
+    rev = "a66aad56af0440e1d6e807518af298264861b2c7";
+    hash = "sha256-Mpc2p+W8PqQ6Os9AJJJwvL00a4cjFKBUTBG5bF+IzL4=";
   };
 
   postPatch = ''
