From: "androvonx95" <androvonx95@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direvent: 5.4 -> 5.5
Date: Mon, 22 Jun 2026 17:58:22 +0000
Message-ID: <534325.patch.57552bb3433d@nixpkgs.nixlore.dev>
In-Reply-To: <534325@nixpkgs.nixlore.dev>
References: <534325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534325/commits/57552bb3433dfae69300517a63197ab00b36f43f
X-GitHub-Login: androvonx95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in 5.5 (2026-06-05): all subprocesses are now terminated before
exit, and a new "shutdown-timeout" configuration statement was added.

https://ftp.gnu.org/gnu/direvent/ (see NEWS)

Assisted-by: Cursor; Claude Opus 4.8
Co-authored-by: Cursor <cursoragent@cursor.com>
---
 pkgs/by-name/di/direvent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/direvent/package.nix b/pkgs/by-name/di/direvent/package.nix
index 80c722a028df..f500c4d1e4fb 100644
--- a/pkgs/by-name/di/direvent/package.nix
+++ b/pkgs/by-name/di/direvent/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "direvent";
-  version = "5.4";
+  version = "5.5";
 
   src = fetchurl {
     url = "mirror://gnu/direvent/direvent-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-HbvGGSqrZ+NFclFIYD1XDGooKDgMlkIVdir5FSTXlbo=";
+    sha256 = "sha256-DhbAtLPm92c+m08x2BqwEjatIvg1OFEvOy9Y+flv3Lc=";
   };
 
   meta = {
