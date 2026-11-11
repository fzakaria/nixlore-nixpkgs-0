From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.Apppapersway: 3.000 -> 3.003
Date: Wed, 11 Nov 2026 09:52:57 +0000
Message-ID: <586653.patch.38a5b492fe56@nixpkgs.nixlore.dev>
In-Reply-To: <586653@nixpkgs.nixlore.dev>
References: <586653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586653/commits/38a5b492fe563df5160212ec88f3bb4f8800471a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 515cf82c2cafc18059ebfb347ae2ef4b361bc6fc)
---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a8ec54188cd5..f98759b6bb44 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1337,10 +1337,10 @@ with self;
 
   Apppapersway = buildPerlPackage rec {
     pname = "App-papersway";
-    version = "3.000";
+    version = "3.003";
     src = fetchurl {
       url = "mirror://cpan/authors/id/S/SP/SPWHITTON/App-papersway-${version}.tar.gz";
-      hash = "sha256-60H7zCtVbBfYOqVKw9X1EjOM7mzjSuPj5IwcDWhC+dE=";
+      hash = "sha256-NzfifKVXV5OQkisHlRkQjF3xNzaERzHuhLg0mA2oDzQ=";
     };
     buildInputs = [
       AnyEvent
