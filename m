From: "acmdf" <233685277+acmdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtabmap: add freenect2 support
Date: Tue, 20 Oct 2026 09:05:15 +0000
Message-ID: <576303.patch.40e51da26617@nixpkgs.nixlore.dev>
In-Reply-To: <576303@nixpkgs.nixlore.dev>
References: <576303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576303/commits/40e51da266179d678c408379642901d163065893
X-GitHub-Login: acmdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtabmap/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index 37d9f03fa53f..3cc5562ed4f7 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -25,6 +25,7 @@
   ceres-solver,
   octomap,
   freenect,
+  freenect2,
   libdc1394,
   libGL,
   libGLU,
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpointmatcher
     octomap
     freenect
+    freenect2
     libdc1394
     librealsense
     qt6.qtbase
