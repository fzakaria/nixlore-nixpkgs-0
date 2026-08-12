From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scopehal-apps: 0.1.1 -> 0.2
Date: Wed, 12 Aug 2026 12:51:54 +0000
Message-ID: <551873.patch.5a9970bc042a@nixpkgs.nixlore.dev>
In-Reply-To: <551873@nixpkgs.nixlore.dev>
References: <551873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551873/commits/5a9970bc042a1fb6a4dd9418cd4ccb6439675f9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scopehal-apps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
index 988f32c71f08..d9a0c01cd7c2 100644
--- a/pkgs/by-name/sc/scopehal-apps/package.nix
+++ b/pkgs/by-name/sc/scopehal-apps/package.nix
@@ -30,7 +30,7 @@
 
 let
   pname = "scopehal-apps";
-  version = "0.1.1";
+  version = "0.2";
 in
 stdenv.mkDerivation {
   pname = "scopehal-apps";
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
     owner = "ngscopeclient";
     repo = "scopehal-apps";
     tag = "v${version}";
-    hash = "sha256-7ZXfxfRa+1fbMj2IDF/boNL/qCy4i9IyMnzIgOZunDw=";
+    hash = "sha256-+nKmBI6QhVkgtg7Mj0lx6YY1Q5qOgRcz2baIjI2bNNI=";
     fetchSubmodules = true;
   };
 
