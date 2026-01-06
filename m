From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] curv: use eigen_5
Date: Tue, 06 Jan 2026 22:23:31 +0000
Message-ID: <477571.patch.f3385542358c@nixpkgs.nixlore.dev>
In-Reply-To: <477571@nixpkgs.nixlore.dev>
References: <477571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477571/commits/f3385542358ca1d2a71f66b7dd53ae9918e5ffba
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index 1bb2201f2ae2..865b021bf54e 100644
--- a/pkgs/by-name/cu/curv/package.nix
+++ b/pkgs/by-name/cu/curv/package.nix
@@ -6,7 +6,7 @@
   git,
   pkg-config,
   boost,
-  eigen_3_4_0,
+  eigen_5,
   glm,
   gcc,
   libGL,
@@ -43,7 +43,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     boost
-    eigen_3_4_0
+    eigen_5
     glm
     libGL
     libpng
