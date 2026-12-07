From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.CatalystPluginAuthentication: 0.10_027 -> 0.10029 (#583075)
Date: Mon, 07 Dec 2026 20:09:49 +0000
Message-ID: <598906.patch.9c060c41ca39@nixpkgs.nixlore.dev>
In-Reply-To: <598906@nixpkgs.nixlore.dev>
References: <598906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598906/commits/9c060c41ca397ada933eac32b2fc0c4910ea2c72
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 8d97f306b3cbf2d48770f7e4d9ea27b7dd0459e3)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d50aa0d6967c..eb1a0aca7364 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3712,10 +3712,10 @@ with self;
 
   CatalystPluginAuthentication = buildPerlPackage {
     pname = "Catalyst-Plugin-Authentication";
-    version = "0.10_027";
+    version = "0.10029";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/E/ET/ETHER/Catalyst-Plugin-Authentication-0.10_027.tar.gz";
-      hash = "sha256-XSnccFKKKnFGYChaHjQh8VSur4hNCXjVPyR6pKugq6w=";
+      url = "mirror://cpan/authors/id/E/ET/ETHER/Catalyst-Plugin-Authentication-0.10029.tar.gz";
+      hash = "sha256-HIxxXmLzSngayCBgvkdmv8MclbsnCeeg7+RpgPL5l7I=";
     };
     buildInputs = [
       TestException
