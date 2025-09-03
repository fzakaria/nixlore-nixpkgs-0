From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gromacs: fix typo in pkgconfig-2025.patch
Date: Wed, 03 Sep 2025 13:11:51 +0000
Message-ID: <439854.patch.2040bacbae49@nixpkgs.nixlore.dev>
In-Reply-To: <439854@nixpkgs.nixlore.dev>
References: <439854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439854/commits/2040bacbae492eb0b85348a3626725271e0eebab
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/molecular-dynamics/gromacs/pkgconfig-2025.patch   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/pkgconfig-2025.patch b/pkgs/applications/science/molecular-dynamics/gromacs/pkgconfig-2025.patch
index f5f5e117ed24..246ffb898b66 100644
--- a/pkgs/applications/science/molecular-dynamics/gromacs/pkgconfig-2025.patch
+++ b/pkgs/applications/science/molecular-dynamics/gromacs/pkgconfig-2025.patch
@@ -30,7 +30,7 @@ index af9b5a6dc0..5f58d549bf 100644
 @@ -1,5 +1,4 @@
 -prefix=@CMAKE_INSTALL_PREFIX@
 -libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
-+libdir=@CMAKE_INSTALL_FULL_LIBDIR
- 
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+
  Name: libgromacs@GMX_LIBS_SUFFIX@
  Description: Gromacs library
