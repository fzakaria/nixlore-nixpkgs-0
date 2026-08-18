From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nautilus: fix missing audio/video properties
Date: Tue, 18 Aug 2026 11:35:11 +0000
Message-ID: <553883.patch.85b1900a3992@nixpkgs.nixlore.dev>
In-Reply-To: <553883@nixpkgs.nixlore.dev>
References: <553883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553883/commits/85b1900a3992e950dd2f4de48389aef44d5358d6
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.1)
---
 pkgs/by-name/na/nautilus/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index d210135a1d87..091a24405d50 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -85,6 +85,10 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
     gnome-user-share
     gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-libav
     gtk4
     libadwaita
     libportal-gtk4
