From: "David Laing" <david@davidlaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucobol: add meta.mainProgram
Date: Mon, 22 Dec 2025 14:11:59 +0000
Message-ID: <473297.patch.76de405b8201@nixpkgs.nixlore.dev>
In-Reply-To: <473297@nixpkgs.nixlore.dev>
References: <473297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473297/commits/76de405b8201c9f51bdae149a51677caac14bb51
X-GitHub-Login: mrdavidlaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set mainProgram to "cobc" (the COBOL compiler) to comply with nixpkgs
meta attribute guidelines.
---
 pkgs/by-name/gn/gnucobol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
index 4a8f7bcd7983..76231551ccc7 100644
--- a/pkgs/by-name/gn/gnucobol/package.nix
+++ b/pkgs/by-name/gn/gnucobol/package.nix
@@ -143,6 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl3Only
       lgpl3Only
     ];
+    mainProgram = "cobc";
     maintainers = with lib.maintainers; [
       lovesegfault
       techknowlogick
