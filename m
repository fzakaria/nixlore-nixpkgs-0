From: "trivaris" <git@trivaris.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] millennium: bump version names to 2.35.0
Date: Wed, 04 Feb 2026 21:13:34 +0000
Message-ID: <487045.patch.aec2b5938a60@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045/commits/aec2b5938a60f94f1ae7a348730ab53bc26ae1f7
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/millennium/assets.nix   | 2 +-
 pkgs/by-name/mi/millennium/frontend.nix | 2 +-
 pkgs/by-name/mi/millennium/package.nix  | 2 +-
 pkgs/by-name/mi/millennium/shims.nix    | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/millennium/assets.nix b/pkgs/by-name/mi/millennium/assets.nix
index 6bb0a8e5e9ff..c8f735c7d90d 100644
--- a/pkgs/by-name/mi/millennium/assets.nix
+++ b/pkgs/by-name/mi/millennium/assets.nix
@@ -6,7 +6,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium-assets";
-  version = "2.34.0";
+  version = "2.35.0";
 
   src = millennium-src;
 
diff --git a/pkgs/by-name/mi/millennium/frontend.nix b/pkgs/by-name/mi/millennium/frontend.nix
index 367a17b8559c..cb25762a4aeb 100644
--- a/pkgs/by-name/mi/millennium/frontend.nix
+++ b/pkgs/by-name/mi/millennium/frontend.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium-frontend";
-  version = "2.34.0";
+  version = "2.35.0";
 
   src = millennium-src;
 
diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
index 9a57b2062deb..fb124aafeca4 100644
--- a/pkgs/by-name/mi/millennium/package.nix
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -43,7 +43,7 @@ let
 in
 multiStdenv.mkDerivation (finalAttrs: {
   pname = "millennium";
-  version = "2.34.0";
+  version = "2.35.0";
 
   src = inputs.millennium-src;
 
diff --git a/pkgs/by-name/mi/millennium/shims.nix b/pkgs/by-name/mi/millennium/shims.nix
index b3a3290b830d..37cddfb7fa29 100644
--- a/pkgs/by-name/mi/millennium/shims.nix
+++ b/pkgs/by-name/mi/millennium/shims.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium-shims";
-  version = "2.34.0";
+  version = "2.35.0";
 
   src = millennium-src;
 
