From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] perlPackages.Minion: 10.31 -> 11.0
Date: Mon, 02 Mar 2026 09:01:29 +0000
Message-ID: <495754.patch.01db2a7998e7@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/01db2a7998e753920150413c943460ed9615909a
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b0719a2f9af3..f87fff93f70f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21994,10 +21994,10 @@ with self;
 
   Minion = buildPerlPackage {
     pname = "Minion";
-    version = "10.31";
+    version = "11.0";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Minion-10.31.tar.gz";
-      hash = "sha256-MGj5kDPmnfCBRbWEqR7iJPTpfcYkLhAiIegiCj8oUDs=";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Minion-11.0.tar.gz";
+      hash = "sha256-+E71qy1suUsy796DMVU7klNDqQBwc1XRggXcKj2s86w=";
     };
     propagatedBuildInputs = [
       Mojolicious
