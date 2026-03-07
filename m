From: "ximimoments" <valentinomartinezferreira456@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] katifetch: init at 13.1
Date: Sat, 07 Mar 2026 23:57:17 +0000
Message-ID: <497735.patch.68d8ed36f919@nixpkgs.nixlore.dev>
In-Reply-To: <497735@nixpkgs.nixlore.dev>
References: <497735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497735/commits/68d8ed36f9199741f41b9e11a06a44bcd965af63
X-GitHub-Login: ximimoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katifetch/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/katifetch/package.nix b/pkgs/by-name/ka/katifetch/package.nix
index 1a7a74fce175..3b33b7cc54ea 100644
--- a/pkgs/by-name/ka/katifetch/package.nix
+++ b/pkgs/by-name/ka/katifetch/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, pciutils, coreutils }:
 
 stdenv.mkDerivation {
   pname = "katifetch";
@@ -11,6 +11,8 @@ stdenv.mkDerivation {
     sha256 = "1y4arp28807z28k9p69qsm0afn71cbwrpx2s3a9g7bxcpqbrnkzy";
   };
 
+  buildInputs = [ pciutils coreutils ];
+
   installPhase = ''
     mkdir -p $out/bin
     cp katifetch.sh $out/bin/katifetch
