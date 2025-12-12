From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fftw: enable strictDeps
Date: Fri, 12 Dec 2025 23:49:02 +0000
Message-ID: <470289.patch.2d9e255fd1ac@nixpkgs.nixlore.dev>
In-Reply-To: <470289@nixpkgs.nixlore.dev>
References: <470289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470289/commits/2d9e255fd1ac41308eebc0b8272eb1bfabb85039
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/fftw/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ff/fftw/package.nix b/pkgs/by-name/ff/fftw/package.nix
index 1ea58f8fa362..ae56ad4b321c 100644
--- a/pkgs/by-name/ff/fftw/package.nix
+++ b/pkgs/by-name/ff/fftw/package.nix
@@ -92,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace configure --replace-fail "-mtune=native" "-mtune=generic"
   '';
 
+  strictDeps = true;
   enableParallelBuilding = true;
 
   nativeCheckInputs = [ perl ];
