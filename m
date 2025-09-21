From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] clasp: update fmt
Date: Sun, 21 Sep 2025 09:36:44 +0000
Message-ID: <444918.patch.4a28ba558e4f@nixpkgs.nixlore.dev>
In-Reply-To: <444918@nixpkgs.nixlore.dev>
References: <444918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444918/commits/4a28ba558e4fb2313b159cf4bf3e94d68987aa65
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/clasp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
index 96e0a0f79222..e5fe8c32e882 100644
--- a/pkgs/development/compilers/clasp/default.nix
+++ b/pkgs/development/compilers/clasp/default.nix
@@ -4,7 +4,7 @@
   fetchzip,
   sbcl,
   pkg-config,
-  fmt_9,
+  fmt,
   gmpxx,
   libelf,
   boost,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     sbcl
     pkg-config
-    fmt_9
+    fmt
     gmpxx
     libelf
     boost
