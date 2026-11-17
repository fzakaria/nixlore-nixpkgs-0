From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] perlPackages.HTTPBody: 1.23 -> 1.24_01
Date: Tue, 17 Nov 2026 12:02:00 +0000
Message-ID: <589485.patch.f4d4988086be@nixpkgs.nixlore.dev>
In-Reply-To: <589485@nixpkgs.nixlore.dev>
References: <589485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589485/commits/f4d4988086be528128afc28a1a579c21376fc797
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-116131, CVE-2026-116132, CVE-2026-116133,
CVE-2026-116134, CVE-2026-116135, CVE-2026-116285, CVE-2026-116531,
CVE-2026-117500 and CVE-2026-117501.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
(cherry picked from commit 479f4d6f11ce9da827b97df9bd6b251ed7f2a5f1)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 45f7a63df6e0..58f7131563bb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16830,10 +16830,10 @@ with self;
 
   HTTPBody = buildPerlPackage {
     pname = "HTTP-Body";
-    version = "1.23";
+    version = "1.24_01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/G/GE/GETTY/HTTP-Body-1.23.tar.gz";
-      hash = "sha256-7OmB9BYWNaL7piFdAlcZXlOMTyNDhFMFAd/bahvY1jY=";
+      url = "mirror://cpan/authors/id/G/GE/GETTY/HTTP-Body-1.24_01.tar.gz";
+      hash = "sha256-lvoSm0qQMhz7N1QZcyPgEz3ekYUCkQt2R20HFn3FO2o=";
     };
     buildInputs = [ TestDeep ];
     propagatedBuildInputs = [ HTTPMessage ];
