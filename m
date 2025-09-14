From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] crystfel: msgpack -> msgpack-c
Date: Sun, 14 Sep 2025 21:48:56 +0000
Message-ID: <443007.patch.b2bda70206c5@nixpkgs.nixlore.dev>
In-Reply-To: <443007@nixpkgs.nixlore.dev>
References: <443007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443007/commits/b2bda70206c58c96ed4f1042824adbb7f254a972
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/physics/crystfel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
index 23804c22c700..b3b17ba772f9 100644
--- a/pkgs/applications/science/physics/crystfel/default.nix
+++ b/pkgs/applications/science/physics/crystfel/default.nix
@@ -25,7 +25,7 @@
   doxygen,
   opencl-headers,
   ncurses,
-  msgpack,
+  msgpack-c,
   fftw,
   zeromq,
   ocl-icd,
@@ -235,7 +235,7 @@ stdenv.mkDerivation rec {
     hdf5
     gsl
     ncurses
-    msgpack
+    msgpack-c
     fftw
     fdip
     zeromq
