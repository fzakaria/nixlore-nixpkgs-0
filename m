From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/50] perlPackages.TimeFake: init at 0.11
Date: Fri, 08 Aug 2025 17:24:08 +0000
Message-ID: <432054.patch.2aea8d6b6b84@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/2aea8d6b6b843a8d927307c2ce41517a74d011ac
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 890fcb5da589..d146c2222808 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -37288,6 +37288,22 @@ with self;
     };
   };
 
+  TimeFake = buildPerlPackage {
+    pname = "Time-Fake";
+    version = "0.11";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/R/RO/ROSULEK/Time-Fake-0.11.tar.gz";
+      hash = "sha256-19J+0vlZUGIkKXHYXdpGbvI9NCC41LL1TVsDRAl6+As=";
+    };
+    meta = {
+      description = "Simulate different times without changing your system clock";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   TimeLocal = buildPerlPackage {
     pname = "Time-Local";
     version = "1.35";
