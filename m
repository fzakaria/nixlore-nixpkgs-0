From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/33] perlPackages.Imager: 1.036 -> 1.040
Date: Mon, 23 Nov 2026 08:21:05 +0000
Message-ID: <592014.patch.4fd3e2b2afa0@nixpkgs.nixlore.dev>
In-Reply-To: <592014@nixpkgs.nixlore.dev>
References: <592014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592014/commits/4fd3e2b2afa08585723ba4e6172e311c2d576580
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-102504 and CVE-2026-102505.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
(cherry picked from commit 92db891dbed50baa04f3dc2bf08824b143cf2ce2)
---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f3d9c766aa99..fdc45de75749 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17388,10 +17388,10 @@ with self;
 
   Imager = buildPerlPackage rec {
     pname = "Imager";
-    version = "1.036";
+    version = "1.040";
     src = fetchurl {
       url = "mirror://cpan/authors/id/T/TO/TONYC/Imager-${version}.tar.gz";
-      hash = "sha256-bxUkz7feTkzmmo9pmetXqujALsliIM/dd0/vtufF3Vw=";
+      hash = "sha256-cv8RRx2G9OgOl1aThS0K7QB4IchaWyJ92vIWIpUUO3g=";
     };
     buildInputs = [
       pkgs.freetype
