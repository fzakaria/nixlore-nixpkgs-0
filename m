From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] gcc: fix description with added languages
Date: Mon, 06 Apr 2026 22:46:59 +0000
Message-ID: <507407.patch.16339d26bfb9@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407/commits/16339d26bfb9c4a76da6307b88f5dc0a356c06c1
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/meta.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/meta.nix b/pkgs/development/compilers/gcc/common/meta.nix
index ba96e80a633f..7ad617bd3f4f 100644
--- a/pkgs/development/compilers/gcc/common/meta.nix
+++ b/pkgs/development/compilers/gcc/common/meta.nix
@@ -19,8 +19,8 @@ in
   description = "GNU Compiler Collection, version ${version}";
   longDescription = ''
     The GNU Compiler Collection includes compiler front ends for C, C++,
-    Objective-C, Fortran, OpenMP for C/C++/Fortran, and Ada, as well as
-    libraries for these languages (libstdc++, libgomp,...).
+    Objective-C, Fortran, OpenMP for C/C++/Fortran, Ada, Go, Rust, Cobol
+    and Algol68 as well as libraries for these languages (libstdc++, libgomp,...).
 
     GCC development is a part of the GNU Project, aiming to improve the
     compiler used in the GNU system including the GNU/Linux variant.
