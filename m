From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] high-tide: add pipewire build input
Date: Wed, 13 Aug 2025 10:03:50 +0000
Message-ID: <433340.patch.3b1eea3a6af6@nixpkgs.nixlore.dev>
In-Reply-To: <433340@nixpkgs.nixlore.dev>
References: <433340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433340/commits/3b1eea3a6af6e500e781042a68df8f9a0418113c
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/high-tide/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index 7aabc641e89c..0b303698d415 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -13,6 +13,7 @@
   gst_all_1,
   libsecret,
   libportal,
+  pipewire,
   nix-update-script,
 }:
 
@@ -41,6 +42,7 @@ python313Packages.buildPythonApplication rec {
     glib-networking
     libadwaita
     libportal
+    pipewire # provides a gstreamer plugin for pipewiresink
   ]
   ++ (with gst_all_1; [
     gstreamer
