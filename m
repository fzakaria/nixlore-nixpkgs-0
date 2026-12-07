From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.CatalystPluginAuthentication: 0.10_027 -> 0.10029 (#583075)
Date: Mon, 07 Dec 2026 19:36:14 +0000
Message-ID: <598899.patch.8d97f306b3cb@nixpkgs.nixlore.dev>
In-Reply-To: <598899@nixpkgs.nixlore.dev>
References: <598899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598899/commits/8d97f306b3cbf2d48770f7e4d9ea27b7dd0459e3
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a6e80fe52369..e26043a41b42 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3810,10 +3810,10 @@ with self;
 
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
