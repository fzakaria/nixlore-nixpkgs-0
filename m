From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] perlPackages.ModuleInstallRepository: 0.06 -> 0.08
Date: Mon, 02 Mar 2026 09:01:38 +0000
Message-ID: <495754.patch.8f122a64e5d4@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/8f122a64e5d4cf4fa75d61a36095e6623692b81c
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f90f11eb7341..b32efc7d4a6c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22677,10 +22677,10 @@ with self;
 
   ModuleInstallRepository = buildPerlPackage {
     pname = "Module-Install-Repository";
-    version = "0.06";
+    version = "0.08";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Module-Install-Repository-0.06.tar.gz";
-      hash = "sha256-AOJZDQkznMzL2qMo0SrY7HfoMaOMmtZjcF5Z7LsYcis=";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Module-Install-Repository-0.08.tar.gz";
+      hash = "sha256-hJIF0NLAZdkWxcx0OKEBrlDsVh4K3IRMDpCoI0SFlfk=";
     };
     buildInputs = [ PathClass ];
     meta = {
