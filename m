From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/50] perlPackages.CookieBakerXS: init at 0.12
Date: Fri, 08 Aug 2025 17:24:04 +0000
Message-ID: <432054.patch.0b3edddb4bfe@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/0b3edddb4bfe3214a56a64803ba702a8bc0c557b
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index cd0e763ad2b6..a788246e7834 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6659,6 +6659,23 @@ with self;
     };
   };
 
+  CookieBakerXS = buildPerlPackage {
+    pname = "Cookie-Baker-XS";
+    version = "0.12";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/K/KA/KAZEBURO/Cookie-Baker-XS-0.12.tar.gz";
+      hash = "sha256-coK9uDb3pvtkU1eM9nS8YWhA4he+FtuEEGCvPb/Ze+s=";
+    };
+    meta = {
+      description = "Boost Cookie::Baker's crush_cookie";
+      homepage = "https://github.com/kazeburo/Cookie-Baker-XS";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   CookieXS = buildPerlPackage {
     pname = "Cookie-XS";
     version = "0.11";
