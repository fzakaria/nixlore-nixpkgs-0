From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] perlPackages.ModuleSignature: 0.87 -> 0.93
Date: Mon, 02 Mar 2026 09:01:41 +0000
Message-ID: <495754.patch.dbb527c9b8a1@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/dbb527c9b8a1540ec907467e2c961884adceeee8
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 30f7644def82..71fec7ea6c1a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22865,10 +22865,10 @@ with self;
 
   ModuleSignature = buildPerlPackage {
     pname = "Module-Signature";
-    version = "0.87";
+    version = "0.93";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AU/AUDREYT/Module-Signature-0.87.tar.gz";
-      hash = "sha256-IU6AVcUP7DcalXQ1IP4mlAAE52FpBjsrROyQoNRdaYI=";
+      url = "mirror://cpan/authors/id/T/TI/TIMLEGGE/Module-Signature-0.93.tar.gz";
+      hash = "sha256-0LEo7DQVJUDwUYe4QSgI7TZhqlfoHBz5WdBsNSlbHzo=";
     };
     buildInputs = [ IPCRun ];
     meta = {
