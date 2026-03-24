From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2026-03-14 -> 11.7-unstable-2026-03-24
Date: Tue, 24 Mar 2026 20:04:24 +0000
Message-ID: <503137.patch.241322f1addc@nixpkgs.nixlore.dev>
In-Reply-To: <503137@nixpkgs.nixlore.dev>
References: <503137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503137/commits/241322f1addcc3d6d5aeef0ae4c01aeb3a9ec97a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index aa446dccc044..dc16844a1664 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2026-03-14";
+  version = "11.7-unstable-2026-03-24";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "18e645b614e053482a8721a0c84c4621586a1676";
-    hash = "sha256-8FGb12BSKZkx9oKg2D2udP7j4V9ZLAhVtWICIDSp7v0=";
+    rev = "cd2667b03715dde80c0188ee117d1853b8c2a05f";
+    hash = "sha256-1+b8yM8JkHRn8b/BsETf5sLWGBN0QSdzQ31NH6Hni0U=";
   };
 
   buildInputs =
