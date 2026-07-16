From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.stringfish: don't use vendored pcre2
Date: Thu, 16 Jul 2026 12:34:52 +0000
Message-ID: <542561.patch.8b3db47ec46b@nixpkgs.nixlore.dev>
In-Reply-To: <542561@nixpkgs.nixlore.dev>
References: <542561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542561/commits/8b3db47ec46b60ad92cf4871216f446bb718cf59
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4b1c9c346888..440ef27aab4e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -857,6 +857,7 @@ let
     sphereTessellation = [ pkgs.pkg-config ];
     stpphawkes = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     string2path = [ pkgs.cargo ];
+    stringfish = [ pkgs.pkg-config ];
     stringi = [ pkgs.pkg-config ];
     survSNP = [ pkgs.gsl ]; # for gsl-config
     surveyvoi = [ pkgs.pkg-config ];
@@ -1576,6 +1577,7 @@ let
     spp = with pkgs; [ zlib.dev ];
     ssh = with pkgs; [ libssh ];
     strawr = [ pkgs.curl ];
+    stringfish = [ pkgs.pcre2 ];
     stringi = [ pkgs.icu74 ];
     stsm = [ pkgs.gsl ];
     surveyvoi = with pkgs; [
