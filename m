From: "Simonas Kazlauskas" <github@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update pkgs/by-name/op/openvino/cmake-install-paths.patch
Date: Sun, 02 Nov 2025 09:40:41 +0000
Message-ID: <457745.patch.b6797ca3622e@nixpkgs.nixlore.dev>
In-Reply-To: <457745@nixpkgs.nixlore.dev>
References: <457745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457745/commits/b6797ca3622e42c37d2603812d40999fda2be766
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: winston <hey@winston.sh>
---
 pkgs/by-name/op/openvino/cmake-install-paths.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvino/cmake-install-paths.patch b/pkgs/by-name/op/openvino/cmake-install-paths.patch
index 7f73b572da5d..1dc49c8ed871 100644
--- a/pkgs/by-name/op/openvino/cmake-install-paths.patch
+++ b/pkgs/by-name/op/openvino/cmake-install-paths.patch
@@ -34,7 +34,7 @@
 +        set(OV_CPACK_ARCHIVEDIR "${CMAKE_INSTALL_LIBDIR}")
      endif()
 -    set(OV_CPACK_PLUGINSDIR ${OV_CPACK_RUNTIMEDIR})
-+    set(OV_CPACK_PLUGINSDIR "${OV_CPACK_RUNTIMEDIR}/openvino")
++    set(OV_CPACK_PLUGINSDIR "${OV_CPACK_RUNTIMEDIR}")
  endmacro()
 
  ov_archive_cpack_set_dirs()
