From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] perlPackages.MCE: 1.901 -> 1.902
Date: Mon, 02 Mar 2026 09:01:02 +0000
Message-ID: <495754.patch.29a84bad5c03@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/29a84bad5c03d298105e6572eb6e3c6b03e774a8
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f534b2ecb96d..5806b658e9ef 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20120,10 +20120,10 @@ with self;
 
   MCE = buildPerlPackage {
     pname = "MCE";
-    version = "1.901";
+    version = "1.902";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MA/MARIOROY/MCE-1.901.tar.gz";
-      hash = "sha256-3RRrHpmFPjPBzbtowgJK7nQGeseDlNUbgdH6so9Q0TU=";
+      url = "mirror://cpan/authors/id/M/MA/MARIOROY/MCE-1.902.tar.gz";
+      hash = "sha256-VZryjVMQMCymNZnlnw3XbDJHtFI0ScJ0XF7xWZaAUaE=";
     };
     meta = {
       description = "Many-Core Engine for Perl providing parallel processing capabilities";
