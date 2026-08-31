From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnulib: enable strictDeps
Date: Mon, 31 Aug 2026 12:42:39 +0000
Message-ID: <558379.patch.d87a26f8a623@nixpkgs.nixlore.dev>
In-Reply-To: <558379@nixpkgs.nixlore.dev>
References: <558379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558379/commits/d87a26f8a623a3e0726025d6b8d0b62c0bbc9628
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnulib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnulib/package.nix b/pkgs/by-name/gn/gnulib/package.nix
index afa89c12dd4d..56dd2c3bddfd 100644
--- a/pkgs/by-name/gn/gnulib/package.nix
+++ b/pkgs/by-name/gn/gnulib/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation {
 
   buildInputs = [ python3 ];
 
+  strictDeps = true;
+
   installPhase = ''
     mkdir -p $out/bin
     cp -r * $out/
