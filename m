From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm-enso-os-greeter: fix build with cmake 4
Date: Thu, 09 Oct 2025 13:14:24 +0000
Message-ID: <450280.patch.b8f576733a6d@nixpkgs.nixlore.dev>
In-Reply-To: <450280@nixpkgs.nixlore.dev>
References: <450280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450280/commits/b8f576733a6de6f6cc1759b4ee700414d1a81080
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/lightdm-enso-os-greeter/fix-paths.patch        | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lightdm-enso-os-greeter/fix-paths.patch b/pkgs/by-name/li/lightdm-enso-os-greeter/fix-paths.patch
index ab3ad2b10e41..8ddee3abf8d9 100644
--- a/pkgs/by-name/li/lightdm-enso-os-greeter/fix-paths.patch
+++ b/pkgs/by-name/li/lightdm-enso-os-greeter/fix-paths.patch
@@ -1,7 +1,16 @@
 diff --git a/greeter/CMakeLists.txt b/greeter/CMakeLists.txt
-index 57aebb0..ab50bff 100644
+index 57aebb0..11c4ca7 100644
 --- a/greeter/CMakeLists.txt
 +++ b/greeter/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ project (greeter)
+-cmake_minimum_required (VERSION 2.8)
+-cmake_policy (VERSION 2.8)
++cmake_minimum_required (VERSION 3.10)
++cmake_policy (VERSION 3.10)
+ 
+ enable_testing ()
+ 
 @@ -9,7 +9,6 @@ list (APPEND CMAKE_MODULE_PATH ${CMAKE_SOURCE_DIR}/cmake)
  set (CONF_DIR "/etc/lightdm")
  set (DATADIR "${CMAKE_INSTALL_PREFIX}/share")
