From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] perlPackages.ModuleInfo: 0.37 -> 0.39
Date: Mon, 02 Mar 2026 09:01:37 +0000
Message-ID: <495754.patch.f73242f53649@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/f73242f536492848e7b5c98d7612a397bcc11327
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f147aed74a93..f90f11eb7341 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22531,10 +22531,10 @@ with self;
 
   ModuleInfo = buildPerlPackage {
     pname = "Module-Info";
-    version = "0.37";
+    version = "0.39";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/N/NE/NEILB/Module-Info-0.37.tar.gz";
-      hash = "sha256-jqgCUpeQsZwfNzoeR9g4FmT5xMH3ao2LvG221zEcJEg=";
+      url = "mirror://cpan/authors/id/N/NE/NEILB/Module-Info-0.39.tar.gz";
+      hash = "sha256-fAH6VseKYDaa71X+Zo9GKisdd419EGlmmU9M+vQw7Qc=";
     };
     buildInputs = [
       TestPod
