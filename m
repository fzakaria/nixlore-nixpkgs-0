From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] identity: add glycin-loaders
Date: Sat, 13 Jun 2026 21:08:14 +0000
Message-ID: <531474.patch.813311dd2cc9@nixpkgs.nixlore.dev>
In-Reply-To: <531474@nixpkgs.nixlore.dev>
References: <531474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531474/commits/813311dd2cc91bac71ca7103e0e288d9316e3ec7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for jxl support

(cherry picked from commit 47bf2e232a04f7c9aaccfdf9263d2f099d7457d9)
---
 pkgs/by-name/id/identity/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/id/identity/package.nix b/pkgs/by-name/id/identity/package.nix
index 3e636485fb7c..b4b95c6ebedb 100644
--- a/pkgs/by-name/id/identity/package.nix
+++ b/pkgs/by-name/id/identity/package.nix
@@ -8,6 +8,7 @@
   desktop-file-utils,
   fetchFromGitLab,
   glib,
+  glycin-loaders,
   gst_all_1,
   gtk4,
   lcms,
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     dav1d
+    glycin-loaders
     gst_all_1.gst-libav
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-base
