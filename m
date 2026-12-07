From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtorch-bin: add a project() call to the passthru test
Date: Mon, 07 Dec 2026 21:09:14 +0000
Message-ID: <598931.patch.54176f22c070@nixpkgs.nixlore.dev>
In-Reply-To: <598931@nixpkgs.nixlore.dev>
References: <598931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598931/commits/54176f22c0702b79ac52ac4ac2c3d7844503518f
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt b/pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt
index dd9af8d25c13..2e21c46d689e 100644
--- a/pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt
+++ b/pkgs/by-name/li/libtorch-bin/test/CMakeLists.txt
@@ -1,4 +1,5 @@
 cmake_minimum_required(VERSION 3.10)
+project(libtorch-test)
 find_package(Torch REQUIRED)
 set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${TORCH_CXX_FLAGS}")
 add_executable(test test.cpp)
