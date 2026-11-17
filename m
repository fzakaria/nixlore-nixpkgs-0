From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] perlPackages.HTTPHeadersActionPack: 0.09 -> 0.10
Date: Tue, 17 Nov 2026 12:02:07 +0000
Message-ID: <589485.patch.17c353cdba81@nixpkgs.nixlore.dev>
In-Reply-To: <589485@nixpkgs.nixlore.dev>
References: <589485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589485/commits/17c353cdba81913db1719eb8089835126ff3929d
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-113877.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
(cherry picked from commit 9b77d5976cfafa35a5550cf46c6a250aba252424)
---
 pkgs/top-level/perl-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2a4e6db801c8..720723fe2625 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17021,13 +17021,14 @@ with self;
 
   HTTPHeadersActionPack = buildPerlPackage {
     pname = "HTTP-Headers-ActionPack";
-    version = "0.09";
+    version = "0.10";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DR/DROLSKY/HTTP-Headers-ActionPack-0.09.tar.gz";
-      hash = "sha256-x4ERq4V+SMaYJJA9S2zoKT/v/GtdZw21UKdn+FOsx9o=";
+      url = "mirror://cpan/authors/id/R/RR/RRWO/HTTP-Headers-ActionPack-0.10.tar.gz";
+      hash = "sha256-ZCl9SVHCtwWZNJs1bqmo9/c/k2fmSsYts5z52iBQaVY=";
     };
     buildInputs = [
       TestFatal
+      TestTimer
       TestWarnings
     ];
     propagatedBuildInputs = [
