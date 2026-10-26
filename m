From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/41] perl5Packages.Xapian: 1.4.27 -> 1.4.31
Date: Mon, 26 Oct 2026 11:59:09 +0000
Message-ID: <579193.patch.059ea5316aa6@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/059ea5316aa670d7ed82bae86867fed366a4b968
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a warning about a version mismatch with pkgs.xapian
---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 03c71f45b562..c09547b30787 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38850,10 +38850,10 @@ with self;
 
   Xapian = buildPerlModule rec {
     pname = "Xapian";
-    version = "1.4.27";
+    version = "1.4.31";
     src = fetchurl {
       url = "https://oligarchy.co.uk/xapian/${version}/xapian-bindings-${version}.tar.xz";
-      sha256 = "1fhq6rydjymmyn79cdza0j4rmlizrrwmf5mx276rlmwyh085wfxs";
+      hash = "sha256-o4zHukGIzAvSfcc2nwOQZ3IEcIehxU8bkzVdXpEDwwQ=";
     };
     nativeBuildInputs = [ pkgs.xapian ];
     strictDeps = true;
