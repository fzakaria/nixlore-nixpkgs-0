From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pari: 2.17.3 -> 2.19.1
Date: Tue, 30 Jun 2026 01:53:31 +0000
Message-ID: <536863.patch.d3494858e290@nixpkgs.nixlore.dev>
In-Reply-To: <536863@nixpkgs.nixlore.dev>
References: <536863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536863/commits/d3494858e2909312851df5ea8978775c0dc1265b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pari/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pari/package.nix b/pkgs/by-name/pa/pari/package.nix
index 4f0c3f7f6f8c..42aee843b492 100644
--- a/pkgs/by-name/pa/pari/package.nix
+++ b/pkgs/by-name/pa/pari/package.nix
@@ -15,7 +15,7 @@ assert withThread -> libpthread-stubs != null;
 
 stdenv.mkDerivation rec {
   pname = "pari";
-  version = "2.17.3";
+  version = "2.19.1";
 
   src = fetchurl {
     urls = [
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
       # old versions are at the url below
       "https://pari.math.u-bordeaux.fr/pub/pari/OLD/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz"
     ];
-    hash = "sha256-jZxPzVhMRo0n4PI8NoNlhyhEUglMSxxATCDEuBBGLcs=";
+    hash = "sha256-QZVTsR/4w+y46QMbfZHXzuADpdch5oX8tJlWXJb+KUM=";
   };
 
   buildInputs = [
