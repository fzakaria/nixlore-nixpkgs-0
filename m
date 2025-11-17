From: "Tomasz Kalisiak" <tomasz.kalisiak3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stb: add missing stb_vorbis.c
Date: Mon, 17 Nov 2025 05:30:53 +0000
Message-ID: <462477.patch.29ed9cacf911@nixpkgs.nixlore.dev>
In-Reply-To: <462477@nixpkgs.nixlore.dev>
References: <462477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462477/commits/29ed9cacf91181ae431698fadbb8e2f941edd9f9
X-GitHub-Login: Bobini1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy C source files to the include directory.
---
 pkgs/by-name/st/stb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stb/package.nix b/pkgs/by-name/st/stb/package.nix
index 881eff8b8bc1..70eb6e5cc450 100644
--- a/pkgs/by-name/st/stb/package.nix
+++ b/pkgs/by-name/st/stb/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
     mkdir -p $out/include/stb
     cp *.h $out/include/stb/
+    cp *.c $out/include/stb/
     runHook postInstall
   '';
 
