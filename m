From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] perlPackages.MetaCPANClient: 2.030000 -> 2.039000
Date: Mon, 02 Mar 2026 09:01:28 +0000
Message-ID: <495754.patch.2325dfb1e5a2@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/2325dfb1e5a226a5137a723e3983b843f14c2630
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2022fa3aa609..b0719a2f9af3 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21765,10 +21765,10 @@ with self;
 
   MetaCPANClient = buildPerlPackage {
     pname = "MetaCPAN-Client";
-    version = "2.030000";
+    version = "2.039000";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MICKEY/MetaCPAN-Client-2.030000.tar.gz";
-      hash = "sha256-2bdlxSN3VPFyYmljgqc4XZCy0BmGl5gXhisWZLBt068=";
+      url = "mirror://cpan/authors/id/M/MI/MICKEY/MetaCPAN-Client-2.039000.tar.gz";
+      hash = "sha256-qFWIPzxi/cxrShRAg8SIuqQv7SVGfesZZJnCjS8WbiU=";
     };
 
     # Most tests are online, so we only include offline tests
@@ -21779,7 +21779,7 @@ with self;
     '';
 
     buildInputs = [
-      LWPProtocolHttps
+      LWPProtocolhttps
       TestFatal
       TestNeeds
     ];
@@ -21787,6 +21787,7 @@ with self;
       IOSocketSSL
       JSONMaybeXS
       Moo
+      NetSSLeay
       RefUtil
       SafeIsa
       TypeTiny
