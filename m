From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/50] perlPackages.RDFNSCurated: init at 1.006
Date: Fri, 08 Aug 2025 17:24:25 +0000
Message-ID: <432054.patch.4346dcc8633e@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/4346dcc8633eb8422a962bfc756456f956898d63
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 00c3a9fcb6e3..ff2309d5b0c5 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -30170,6 +30170,23 @@ with self;
     };
   };
 
+  RDFNSCurated = buildPerlPackage {
+    pname = "RDF-NS-Curated";
+    version = "1.006";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/K/KJ/KJETILK/RDF-NS-Curated-1.006.tar.gz";
+      hash = "sha256-OtAJkzN6Rc6w3vholMu3zE5Mom33K8q9Vc0QakoIzbs=";
+    };
+    meta = {
+      description = "A curated set of RDF prefixes";
+      homepage = "https://github.com/perlrdf/p5-rdf-ns-curated";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   RDFQuery = buildPerlPackage {
     pname = "RDFQuery";
     version = "2.919";
