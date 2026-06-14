From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] identity: add glycin-loaders
Date: Sun, 14 Jun 2026 00:11:56 +0000
Message-ID: <531500.patch.47bf2e232a04@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/47bf2e232a04f7c9aaccfdf9263d2f099d7457d9
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for jxl support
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
