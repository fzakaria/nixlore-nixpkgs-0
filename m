From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hollywood: move definition out of top-level
Date: Thu, 17 Jul 2025 22:00:16 +0000
Message-ID: <426218.patch.30919bd4e0f2@nixpkgs.nixlore.dev>
In-Reply-To: <426218@nixpkgs.nixlore.dev>
References: <426218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426218/commits/30919bd4e0f273657b8d223086491382648799f6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hollywood/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/hollywood/package.nix b/pkgs/by-name/ho/hollywood/package.nix
index 3761121dabd3..c45f76163b3a 100644
--- a/pkgs/by-name/ho/hollywood/package.nix
+++ b/pkgs/by-name/ho/hollywood/package.nix
@@ -8,7 +8,7 @@
   atop,
   bmon,
   cmatrix,
-  pygments,
+  python3Packages,
   moreutils,
   util-linux,
   jp2a,
@@ -57,7 +57,7 @@ stdenv.mkDerivation {
         atop
         bmon
         cmatrix
-        pygments
+        python3Packages.pygments
         moreutils
         util-linux
         man
