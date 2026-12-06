From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] perlPackages.JSONPP: remove, part of perl
Date: Sun, 06 Dec 2026 20:11:29 +0000
Message-ID: <598439.patch.80455985a115@nixpkgs.nixlore.dev>
In-Reply-To: <598439@nixpkgs.nixlore.dev>
References: <598439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598439/commits/80455985a1159d2ed85f5df97d687266870ba2f9
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 21915be91e8d..b930316d2be4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18731,23 +18731,6 @@ with self;
     };
   };
 
-  JSONPP = buildPerlPackage {
-    pname = "JSON-PP";
-    version = "4.16";
-    src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/JSON-PP-4.16.tar.gz";
-      hash = "sha256-i8LxYrr8QmRcSJkFrXJUDw08KEs2DJYpkJUYPDDMl4k=";
-    };
-    meta = {
-      description = "JSON::XS compatible pure-Perl module";
-      license = with lib.licenses; [
-        artistic1
-        gpl1Plus
-      ];
-      mainProgram = "json_pp";
-    };
-  };
-
   JSONPPCompat5006 = buildPerlPackage {
     pname = "JSON-PP-Compat5006";
     version = "1.09";
@@ -40160,6 +40143,8 @@ with self;
   threadsshared = null; # part of Perl 5.30.3
   ThreadQueue = null; # part of Perl 5.30.3
 
+  JSONPP = null; # part of Perl 5.38
+
   ArchiveZip_1_53 = self.ArchiveZip;
   Autobox = self.autobox;
   CommonSense = self.commonsense; # For backwards compatibility.
