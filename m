From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] high-tide: add missing glib-networking dependency
Date: Fri, 18 Jul 2025 18:50:09 +0000
Message-ID: <426459.patch.626d3e6e6893@nixpkgs.nixlore.dev>
In-Reply-To: <426459@nixpkgs.nixlore.dev>
References: <426459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426459/commits/626d3e6e6893a048be434b76bfad0b20f7acc738
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed for gstreamer to support TLS
---
 pkgs/by-name/hi/high-tide/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index 88c0abe2c1e9..3bd740c7a68a 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -9,6 +9,7 @@
   blueprint-compiler,
   desktop-file-utils,
   libadwaita,
+  glib-networking,
   gst_all_1,
   libsecret,
   libportal,
@@ -38,6 +39,7 @@ python313Packages.buildPythonApplication rec {
 
   buildInputs =
     [
+      glib-networking
       libadwaita
       libportal
     ]
