From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] previewqt: 5.0 -> 6.0
Date: Sun, 04 Oct 2026 23:59:07 +0000
Message-ID: <570321.patch.8f89cbf5e607@nixpkgs.nixlore.dev>
In-Reply-To: <570321@nixpkgs.nixlore.dev>
References: <570321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570321/commits/8f89cbf5e607a5831cc1a3c75c42119dbf406c6a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/previewqt/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/previewqt/package.nix b/pkgs/by-name/pr/previewqt/package.nix
index eba8d5e42f61..e37371f593b2 100644
--- a/pkgs/by-name/pr/previewqt/package.nix
+++ b/pkgs/by-name/pr/previewqt/package.nix
@@ -4,9 +4,11 @@
   exiv2,
   fetchFromGitLab,
   imagemagick,
+  libappimage,
   libarchive,
   libraw,
   mpv,
+  openslide,
   pkg-config,
   qt6Packages,
   withSyntaxHighlighting ? stdenv.hostPlatform.isLinux,
@@ -18,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "previewqt";
-  version = "5.0";
+  version = "6.0";
 
   src = fetchFromGitLab {
     owner = "lspies";
     repo = "previewqt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OvLJWuLrd7A9px0fF2pRN5frLF4Q5PCG/PxKjdLmC/g=";
+    hash = "sha256-Bbucjh8AJmH+YmyUDs0B89jwh0YewT2O6az6yuAPo10=";
   };
 
   nativeBuildInputs = [
@@ -37,9 +39,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     exiv2
     imagemagick
+    libappimage
     libarchive
     libraw
     mpv
+    openslide
     resvg
     vips
   ]
