From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/50] perlPackages.XMLNamespaceFactory: init at 1.02
Date: Fri, 08 Aug 2025 17:24:13 +0000
Message-ID: <432054.patch.a718b5b92809@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/a718b5b92809a477976ba0a6d72c01dea5bc53f5
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 348bff18b3a2..232be601cead 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39057,6 +39057,23 @@ with self;
     };
   };
 
+  XMLNamespaceFactory = buildPerlPackage {
+    pname = "XML-NamespaceFactory";
+    version = "1.02";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/P/PE/PERIGRIN/XML-NamespaceFactory-1.02.tar.gz";
+      hash = "sha256-lLbdDfSo3IzoNiPl0jQTQz/xoBowLoIVQlIZsewZuyM=";
+    };
+    meta = {
+      description = "Simple factory objects for SAX namespaced names";
+      homepage = "https://github.com/perigrin/xml-namespacefactory";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   XMLNamespaceSupport = buildPerlPackage {
     pname = "XML-NamespaceSupport";
     version = "1.12";
