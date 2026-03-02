From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] perlPackages.Inline: 0.86 -> 0.87
Date: Mon, 02 Mar 2026 09:00:47 +0000
Message-ID: <495754.patch.569a832fc85d@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/569a832fc85dd5093337864c1f29ec1edcdc151e
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 569cdff2df52..dbf054238c00 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18368,10 +18368,10 @@ with self;
 
   Inline = buildPerlPackage {
     pname = "Inline";
-    version = "0.86";
+    version = "0.87";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/I/IN/INGY/Inline-0.86.tar.gz";
-      hash = "sha256-UQp94tARsNuAsIdOjA9zkAEJkQAK4TXP90dN8ebVHjo=";
+      url = "mirror://cpan/authors/id/I/IN/INGY/Inline-0.87.tar.gz";
+      hash = "sha256-EF5CcazhwbWiZNdx/xEdi5KLJWACiIIihix76WhvOcU=";
     };
     buildInputs = [ TestWarn ];
     meta = {
