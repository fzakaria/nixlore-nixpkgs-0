From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] high-tide: add gst-plugins-bad
Date: Thu, 06 Nov 2025 11:51:20 +0000
Message-ID: <459121.patch.bb0522505056@nixpkgs.nixlore.dev>
In-Reply-To: <459121@nixpkgs.nixlore.dev>
References: <459121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459121/commits/bb0522505056d85c7a2bd322be8a19a4e49d187c
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/high-tide/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index b19baef569a7..ac3b3d85f244 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -49,6 +49,7 @@ python313Packages.buildPythonApplication rec {
     gstreamer
     gst-plugins-base
     gst-plugins-good
+    gst-plugins-bad
     libsecret
   ]);
 
