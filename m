From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnulib: enable structuredAttrs
Date: Mon, 31 Aug 2026 12:42:40 +0000
Message-ID: <558379.patch.8a472d97616d@nixpkgs.nixlore.dev>
In-Reply-To: <558379@nixpkgs.nixlore.dev>
References: <558379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558379/commits/8a472d97616da3e28db2c844f2de1b703026af12
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnulib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnulib/package.nix b/pkgs/by-name/gn/gnulib/package.nix
index 56dd2c3bddfd..56effb7fb204 100644
--- a/pkgs/by-name/gn/gnulib/package.nix
+++ b/pkgs/by-name/gn/gnulib/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation {
     memcpy-fix-backport-250512 = ./memcpy-fix-backport-250512.patch;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Central location for code to be shared among GNU packages";
     homepage = "https://www.gnu.org/software/gnulib/";
