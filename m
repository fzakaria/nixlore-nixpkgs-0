From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbitcoin: 0.9.2 -> 0.10.0
Date: Mon, 30 Nov 2026 06:23:42 +0000
Message-ID: <595405.patch.3d7fba6a99f2@nixpkgs.nixlore.dev>
In-Reply-To: <595405@nixpkgs.nixlore.dev>
References: <595405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595405/commits/3d7fba6a99f26ae8d75e502ea15f7e25d06fd466
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbitcoin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rb/rbitcoin/package.nix b/pkgs/by-name/rb/rbitcoin/package.nix
index b4dccc25772e..ee9bbcdadc2f 100644
--- a/pkgs/by-name/rb/rbitcoin/package.nix
+++ b/pkgs/by-name/rb/rbitcoin/package.nix
@@ -10,16 +10,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "rbitcoin";
-  version = "0.9.2";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "rbitcoin-org";
     repo = "rbitcoin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3pYDoPeu/ymprsZ7qm0bPJ3dN4YgmfxMpY77BFNVeRg=";
+    hash = "sha256-lWajvB0BozA+ww28sB38ov0vAyxR1ocLlJu90u9JBas=";
   };
 
-  cargoHash = "sha256-0b2CnMuJ2iNgjPBhh3h74X4zn0rn+nWmuCnVpf43710=";
+  cargoHash = "sha256-o4fIoC8X+mGAtsmkUyONxWIaGUWgxfgUmTZfpCboifg=";
 
   cargoBuildFlags = [
     "-p"
