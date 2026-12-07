From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtorch-bin: fix passthru test with CMake 4
Date: Mon, 07 Dec 2026 21:09:13 +0000
Message-ID: <598931.patch.68a3f9ee9550@nixpkgs.nixlore.dev>
In-Reply-To: <598931@nixpkgs.nixlore.dev>
References: <598931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598931/commits/68a3f9ee9550c6021d6f32fecc9376f915ef422a
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt b/pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt
index 4e96704a4c17..dd9af8d25c13 100644
--- a/pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt
+++ b/pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt
@@ -1,4 +1,4 @@
-cmake_minimum_required(VERSION 3.0)
+cmake_minimum_required(VERSION 3.10)
 find_package(Torch REQUIRED)
 set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${TORCH_CXX_FLAGS}")
 add_executable(test test.cpp)
