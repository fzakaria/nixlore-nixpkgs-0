From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] perlPackages.ImageInfo: 1.44 -> 1.45
Date: Mon, 02 Mar 2026 09:00:45 +0000
Message-ID: <495754.patch.b6958403e101@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/b6958403e101e8affbb527d5e0d11b611dd2d83d
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index dd2d2105eef8..17f2f8fb442f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17465,10 +17465,10 @@ with self;
 
   ImageInfo = buildPerlPackage {
     pname = "Image-Info";
-    version = "1.44";
+    version = "1.45";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SREZIC/Image-Info-1.44.tar.gz";
-      hash = "sha256-y3/GXdHv/gHrR8HHmlLdFlT0KOOpfbHvI7EmzgFjbw0=";
+      url = "mirror://cpan/authors/id/S/SR/SREZIC/Image-Info-1.45.tar.gz";
+      hash = "sha256-nWwdKMKbE3saUVLmKAg9hDdXczbYvqGRYF3aINVbNTk=";
     };
     propagatedBuildInputs = [ IOStringy ];
     meta = {
