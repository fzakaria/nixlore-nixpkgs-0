From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] taterclient-ddnet: 10.7.0 -> 10.8.1
Date: Sat, 24 Jan 2026 03:50:12 +0000
Message-ID: <483261.patch.4299f364dcb2@nixpkgs.nixlore.dev>
In-Reply-To: <483261@nixpkgs.nixlore.dev>
References: <483261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483261/commits/4299f364dcb238da7c450894ee11203e405872c6
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taterclient-ddnet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taterclient-ddnet/package.nix b/pkgs/by-name/ta/taterclient-ddnet/package.nix
index e51085032ae9..5952923e7ad3 100644
--- a/pkgs/by-name/ta/taterclient-ddnet/package.nix
+++ b/pkgs/by-name/ta/taterclient-ddnet/package.nix
@@ -33,13 +33,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "taterclient-ddnet";
-  version = "10.7.0";
+  version = "10.8.1";
 
   src = fetchFromGitHub {
     owner = "TaterClient";
     repo = "TClient";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-9d4vKrWuDW2E1PXs4yRAyR6zNPfYEclW8RfHNnpkpyc=";
+    hash = "sha256-yPGXbTxbj+hsdygC68TRtzVg+flEAxqNnhd9smbbekU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
