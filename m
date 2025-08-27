From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fire: 1.0.2-unstable-2025-07-05 -> 1.0.2-unstable-2025-08-16
Date: Wed, 27 Aug 2025 11:34:01 +0000
Message-ID: <437483.patch.a19cc51d2de2@nixpkgs.nixlore.dev>
In-Reply-To: <437483@nixpkgs.nixlore.dev>
References: <437483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437483/commits/a19cc51d2de2beaa6c8fb440ae03fb92ed5da797
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fire/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
index f76222308dbd..f1c9268a0da8 100644
--- a/pkgs/by-name/fi/fire/package.nix
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -78,14 +78,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fire";
-  version = "1.0.2-unstable-2025-07-05";
+  version = "1.0.2-unstable-2025-08-16";
 
   src = fetchFromGitHub {
     owner = "jerryuhoo";
     repo = "Fire";
-    rev = "a0553c6fcced4919871771da3add390e931e29de";
+    rev = "e74e9351a18921c5b7419646eee377e38524c47a";
     fetchSubmodules = true;
-    hash = "sha256-bHqWP3EZQg42OBi44Z1RvkIB2Ou0dDxgBLcidgxaMU8=";
+    hash = "sha256-2hx5nba7o+ot+KtypSZJb3pKJk8mUIdI1sNqnT2va0Q=";
   };
 
   postPatch =
