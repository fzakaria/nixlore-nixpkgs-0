From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/50] perlPackages.SubInfix: init at 0.004
Date: Fri, 08 Aug 2025 17:24:31 +0000
Message-ID: <432054.patch.174518a02612@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/174518a026122f066a6c5cd99b0af13e0b08167a
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index dcd5d2286149..b58a526633c9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -32646,6 +32646,26 @@ with self;
     };
   };
 
+  SubInfix = buildPerlPackage {
+    pname = "Sub-Infix";
+    version = "0.004";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TOBYINK/Sub-Infix-0.004.tar.gz";
+      hash = "sha256-XK6q2marSv39rlbAI+CZiAVDqafB+THyCoNNWIHBXss=";
+    };
+    checkInputs = [
+      TestFatal
+    ];
+    meta = {
+      description = "Create a fake infix operator";
+      homepage = "https://github.com/tobyink/p5-sub-infix";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   SubInfo = buildPerlPackage {
     pname = "Sub-Info";
     version = "0.002";
