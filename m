From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.CryptJWT: 0.035 -> 0.038 (#594122)
Date: Mon, 07 Dec 2026 05:11:40 +0000
Message-ID: <598606.patch.09a264bd430c@nixpkgs.nixlore.dev>
In-Reply-To: <598606@nixpkgs.nixlore.dev>
References: <598606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598606/commits/09a264bd430c77678304cad952b515d044319876
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 4f83c02a4762d7140a0e571ebd9f79878df57093)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 09f263062f85..e94ade74b9da 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7311,10 +7311,10 @@ with self;
 
   CryptJWT = buildPerlPackage {
     pname = "Crypt-JWT";
-    version = "0.035";
+    version = "0.038";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIK/Crypt-JWT-0.035.tar.gz";
-      hash = "sha256-XPvVX63DrtNtZ0/AU6zoZ7XT4aTOiiDPu3wmef3wlkE=";
+      url = "mirror://cpan/authors/id/M/MI/MIK/Crypt-JWT-0.038.tar.gz";
+      hash = "sha256-Fg5k4mz86BVWufN22rRTX/Che4D0TR/+P0GXenhcUcM=";
     };
     propagatedBuildInputs = [
       CryptX
