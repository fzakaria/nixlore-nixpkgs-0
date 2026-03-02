From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] perlPackages.MojoPg: 4.27 -> 4.28
Date: Mon, 02 Mar 2026 09:01:44 +0000
Message-ID: <495754.patch.0dce0739baed@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/0dce0739baed1d9e683b5e6e2521fa11a1ebe632
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e2c82f466fdb..7978b5a746bd 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23348,10 +23348,10 @@ with self;
 
   MojoPg = buildPerlPackage {
     pname = "Mojo-Pg";
-    version = "4.27";
+    version = "4.28";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Mojo-Pg-4.27.tar.gz";
-      hash = "sha256-oyLI3wDj5WVf300LernXmSiTIOKfZP6ZrHrxJEhO+dg=";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Mojo-Pg-4.28.tar.gz";
+      hash = "sha256-7YuqMc04jIL9N4rDdVAvGOUnbXgRtukfkDiY7CJ/3yE=";
     };
     propagatedBuildInputs = [
       DBDPg
