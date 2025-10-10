From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alglib: fix build with CMake 4
Date: Fri, 10 Oct 2025 07:44:16 +0000
Message-ID: <450595.patch.846cd6f35496@nixpkgs.nixlore.dev>
In-Reply-To: <450595@nixpkgs.nixlore.dev>
References: <450595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450595/commits/846cd6f35496cc94df9a6be9fa392aab44a241bb
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/450584
Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/al/alglib/patch-alglib-CMakeLists.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alglib/patch-alglib-CMakeLists.patch b/pkgs/by-name/al/alglib/patch-alglib-CMakeLists.patch
index b91a0c0aefd6..5522aa20a481 100644
--- a/pkgs/by-name/al/alglib/patch-alglib-CMakeLists.patch
+++ b/pkgs/by-name/al/alglib/patch-alglib-CMakeLists.patch
@@ -1,7 +1,7 @@
 --- /dev/null
 +++ b/CMakeLists.txt
 @@ -0,0 +1,20 @@
-+cmake_minimum_required(VERSION 2.8)
++cmake_minimum_required(VERSION 3.10)
 +
 +project(alglib3 CXX)
 +
