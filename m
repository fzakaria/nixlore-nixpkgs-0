From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] perlPackages.MojoDOM58: 3.001 -> 3.003
Date: Tue, 03 Nov 2026 01:19:21 +0000
Message-ID: <582503.patch.ac7802516609@nixpkgs.nixlore.dev>
In-Reply-To: <582503@nixpkgs.nixlore.dev>
References: <582503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582503/commits/ac7802516609734149c2e0a64a80e4b873a61435
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 19b5f22826dc..176a1e5586dd 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22939,10 +22939,10 @@ with self;
 
   MojoDOM58 = buildPerlPackage {
     pname = "Mojo-DOM58";
-    version = "3.001";
+    version = "3.003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DB/DBOOK/Mojo-DOM58-3.001.tar.gz";
-      hash = "sha256-GLJtVB5TFEFa3d8xQ2nZQMi6BrESNMpQb9vmzyJPV5Y=";
+      url = "mirror://cpan/authors/id/D/DB/DBOOK/Mojo-DOM58-3.003.tar.gz";
+      hash = "sha256-DH2A1biVSo4EDee2VaFTMdL6ksZtLmhQtW2w7L5PCe0=";
     };
     meta = {
       description = "Minimalistic HTML/XML DOM parser with CSS selectors";
