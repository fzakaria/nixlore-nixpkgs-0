From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] perlPackages.MacPropertyList: 1.504 -> 1.606
Date: Mon, 02 Mar 2026 09:01:08 +0000
Message-ID: <495754.patch.c574fbaea010@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/c574fbaea0102443a534a38f8b64d0248a8ee758
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index ebeed9b766f9..a565733a5a69 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20569,12 +20569,15 @@ with self;
 
   MacPropertyList = buildPerlPackage {
     pname = "Mac-PropertyList";
-    version = "1.504";
+    version = "1.606";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/B/BD/BDFOY/Mac-PropertyList-1.504.tar.gz";
-      hash = "sha256-aIl96Yw2j76c22iF1H3qADxG7Ho3MmNSPvZkVwc7eq4=";
+      url = "mirror://cpan/authors/id/B/BR/BRIANDFOY/Mac-PropertyList-1.606.tar.gz";
+      hash = "sha256-yA+fsbqHm3lETHMLi65yQkms+ahEvLTSCMcHBpnSCQk=";
     };
-    propagatedBuildInputs = [ XMLEntities ];
+    propagatedBuildInputs = [
+      HTMLParser
+      XMLEntities
+    ];
     meta = {
       description = "Work with Mac plists at a low level";
       homepage = "https://github.com/briandfoy/mac-propertylist";
