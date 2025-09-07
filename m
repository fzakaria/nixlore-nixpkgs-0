From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cp2k: fix pkg-config patch
Date: Sun, 07 Sep 2025 19:16:34 +0000
Message-ID: <441016.patch.79ce959f229e@nixpkgs.nixlore.dev>
In-Reply-To: <441016@nixpkgs.nixlore.dev>
References: <441016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441016/commits/79ce959f229e2e4cc997ea089f1721668f7ed7dc
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cp2k/pkgconfig.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cp2k/pkgconfig.patch b/pkgs/by-name/cp/cp2k/pkgconfig.patch
index 2194d3a97d01..8103d3b764d8 100644
--- a/pkgs/by-name/cp/cp2k/pkgconfig.patch
+++ b/pkgs/by-name/cp/cp2k/pkgconfig.patch
@@ -7,8 +7,8 @@ index 618af55e28..8d08a51a0c 100644
  exec_prefix="${prefix}"
 -libdir="${prefix}/@CMAKE_INSTALL_LIBDIR@"
 -includedir="${prefix}/@CMAKE_INSTALL_INCLUDEDIR@"
-+libdir=CMAKE_INSTALL_FULL_LIBDIR@"
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@"
 +includedir="@CMAKE_INSTALL_FULL_INCLUDEDIR@"
- 
+
  Name: @PROJECT_NAME@
  Description: @CMAKE_PROJECT_DESCRIPTION@
