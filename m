From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/50] perlPackages.CryptCamellia: init at 2.02
Date: Fri, 08 Aug 2025 17:24:01 +0000
Message-ID: <432054.patch.c0ea516d1078@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/c0ea516d10784de68f812923340b946176a6aa23
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 69718681fcda..6f00e7bc4757 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7072,6 +7072,24 @@ with self;
     };
   };
 
+  CryptCamellia = buildPerlPackage {
+    pname = "Crypt-Camellia";
+    version = "2.02";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/O/OY/OYAMA/Crypt-Camellia-2.02.tar.gz";
+      hash = "sha256-fDo3VJF3cdmz0N/7cVDQ+yYiLk+ag8PIp3m4sAA5E9I=";
+    };
+    meta = {
+      description = "Perl Camellia encryption module";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+        gpl2Only
+        mit
+      ];
+    };
+  };
+
   CryptCBC = buildPerlPackage {
     pname = "Crypt-CBC";
     version = "2.33";
