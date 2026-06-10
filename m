From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.doctest: 0.8.1 -> 0.8.2
Date: Wed, 10 Jun 2026 07:57:44 +0000
Message-ID: <530256.patch.677f5afa2a8e@nixpkgs.nixlore.dev>
In-Reply-To: <530256@nixpkgs.nixlore.dev>
References: <530256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530256/commits/677f5afa2a8e8c77b697d6f77006a94ae75da2b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/doctest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/doctest/default.nix b/pkgs/development/octave-modules/doctest/default.nix
index aa7a53ac26d3..90865124ba99 100644
--- a/pkgs/development/octave-modules/doctest/default.nix
+++ b/pkgs/development/octave-modules/doctest/default.nix
@@ -6,11 +6,11 @@
 
 buildOctavePackage rec {
   pname = "doctest";
-  version = "0.8.1";
+  version = "0.8.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-dmZpgnz2vNd1AmDKhpNTZW1UEvBNUUv+rRn3VsnSeuk=";
+    sha256 = "sha256-olJtj4P4svur+rNWEc/yQKiPf+9wE4fWkky1NXGjKDo=";
   };
 
   meta = {
