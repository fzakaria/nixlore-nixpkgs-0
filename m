From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daikhan: 0.1-alpha4 -> 0.1-alpha5
Date: Sat, 20 Dec 2025 15:09:50 +0000
Message-ID: <472726.patch.e9064d8feada@nixpkgs.nixlore.dev>
In-Reply-To: <472726@nixpkgs.nixlore.dev>
References: <472726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472726/commits/e9064d8feadad5f87cd97f69b0776d11f4f87990
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daikhan/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daikhan/package.nix b/pkgs/by-name/da/daikhan/package.nix
index 136a40931a14..ec7c62f5e3f8 100644
--- a/pkgs/by-name/da/daikhan/package.nix
+++ b/pkgs/by-name/da/daikhan/package.nix
@@ -12,19 +12,21 @@
   blueprint-compiler,
   wrapGAppsHook4,
   libadwaita,
+  libgee,
   gst_all_1,
+  sqlite,
   xxHash,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "daikhan";
-  version = "0.1-alpha4";
+  version = "0.1-alpha5";
 
   src = fetchFromGitLab {
     owner = "daikhan";
     repo = "daikhan";
     tag = finalAttrs.version;
-    hash = "sha256-ocaeAm7ug56v9x4oPsfSeKp151OU1HuXkvm1WBazCC4=";
+    hash = "sha256-pnvpjb/NqktZJJp3pkVpgYnJJzq+790CcmiVbDUQ4bs=";
   };
 
   nativeBuildInputs = [
@@ -41,12 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libadwaita
+    libgee
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
     gst_all_1.gst-plugins-rs
+    sqlite
     xxHash
   ];
 
