From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.CryptJWT: 0.035 -> 0.038 (#594122)
Date: Sun, 06 Dec 2026 17:45:09 +0000
Message-ID: <598388.patch.4f83c02a4762@nixpkgs.nixlore.dev>
In-Reply-To: <598388@nixpkgs.nixlore.dev>
References: <598388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598388/commits/4f83c02a4762d7140a0e571ebd9f79878df57093
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 21915be91e8d..276f518ff2fc 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7365,10 +7365,10 @@ with self;
 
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
