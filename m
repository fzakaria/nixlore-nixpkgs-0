From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/50] perlPackages.XMLNamespace: init at 0.02
Date: Fri, 08 Aug 2025 17:24:15 +0000
Message-ID: <432054.patch.99bdf9047885@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/99bdf9047885aa7d1bd8eceb057e359d6f1824b8
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6d14177be110..67880591ee5f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39076,6 +39076,22 @@ with self;
     };
   };
 
+  XMLNamespace = buildPerlPackage {
+    pname = "XML-Namespace";
+    version = "0.02";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/A/AB/ABW/XML-Namespace-0.02.tar.gz";
+      hash = "sha256-n6KVP3GFeV6z7EAg0Zrbdath/Vj0Nakim+5yfpHUWaM=";
+    };
+    meta = {
+      description = "Simple support for XML Namespaces";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   XMLNamespaceFactory = buildPerlPackage {
     pname = "XML-NamespaceFactory";
     version = "1.02";
