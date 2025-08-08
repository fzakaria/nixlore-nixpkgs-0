From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/50] perlPackages.MathCartesianProduct: init at 1.009
Date: Fri, 08 Aug 2025 17:24:22 +0000
Message-ID: <432054.patch.255bc5c92cb6@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/255bc5c92cb67f1d8e40b521794a8854b783c8ab
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c7bc27202c1e..fafd5eedfc34 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20966,6 +20966,22 @@ with self;
     };
   };
 
+  MathCartesianProduct = buildPerlModule {
+    pname = "Math-Cartesian-Product";
+    version = "1.009";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PR/PRBRENAN/Math-Cartesian-Product-1.009.tar.gz";
+      hash = "sha256-0L8k5WquvkfJ220Jwle8O/WvLQ1p8GD+M8GAqccZnzI=";
+    };
+    meta = {
+      description = "Generate the Cartesian product of zero or more lists";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   MathBigInt = buildPerlPackage {
     pname = "Math-BigInt";
     version = "1.999842";
