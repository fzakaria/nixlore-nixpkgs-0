From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/50] perlPackages.SubCurrent: init at 0.03
Date: Fri, 08 Aug 2025 17:23:53 +0000
Message-ID: <432054.patch.3b086b88aedb@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/3b086b88aedb386838c539e271003e3b26eb0491
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f25dfae6c205..d7530d84dac3 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -31828,6 +31828,23 @@ with self;
     };
   };
 
+  SubCurrent = buildPerlPackage {
+    pname = "Sub-Current";
+    version = "0.03";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RG/RGARCIA/Sub-Current-0.03.tar.gz";
+      hash = "sha256-xqgATQAVlbHPdkueQJxfJFyD2qJJDuG7vlcM58aV5hA=";
+    };
+    meta = {
+      description = "Get the current subroutine";
+      homepage = "https://github.com/rgs/p5-Sub-Current";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   SubExporter = buildPerlPackage {
     pname = "Sub-Exporter";
     version = "0.990";
