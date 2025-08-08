From: "Ayman Bagabas" <ayman.bagabas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perl540Packages.CryptURandom: 0.39 -> to 0.54
Date: Fri, 08 Aug 2025 18:52:29 +0000
Message-ID: <432069.patch.a734ea8f912b@nixpkgs.nixlore.dev>
In-Reply-To: <432069@nixpkgs.nixlore.dev>
References: <432069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432069/commits/a734ea8f912b946a4e39eda0e4468d3a323e1fad
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://metacpan.org/release/DDICK/Crypt-URandom-0.54/source/Changes
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 1c4a899c4dff..1570c850be43 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7419,10 +7419,10 @@ with self;
 
   CryptURandom = buildPerlPackage {
     pname = "Crypt-URandom";
-    version = "0.39";
+    version = "0.54";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DD/DDICK/Crypt-URandom-0.39.tar.gz";
-      hash = "sha256-Jol7PPualWAJFRLWCHMaPVv08pn20Pj3LIXzmQEkQSI=";
+      url = "mirror://cpan/authors/id/D/DD/DDICK/Crypt-URandom-0.54.tar.gz";
+      hash = "sha256-SnPNOUkzMo2khKrrhkXXNbNUZd9gEJ5VngoosGYFOlc=";
     };
     meta = {
       description = "Provide non blocking randomness";
