From: "acmdf" <233685277+acmdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rtabmap: add openni2 support
Date: Tue, 20 Oct 2026 11:36:54 +0000
Message-ID: <576363.patch.0f92a6813902@nixpkgs.nixlore.dev>
In-Reply-To: <576363@nixpkgs.nixlore.dev>
References: <576363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576363/commits/0f92a681390296502d98b92748d30ca07b7c7dd5
X-GitHub-Login: acmdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtabmap/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index 37d9f03fa53f..05e8aba3d2fc 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -32,6 +32,7 @@
   vtkWithQt6,
   zed-open-capture,
   hidapi,
+  openni2,
 
   # passthru
   gitUpdater,
@@ -91,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     zed-open-capture
     hidapi
+    openni2
   ];
 
   # Configure environment variables
