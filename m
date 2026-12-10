From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbitcoin: 0.10.0 -> 0.10.2
Date: Thu, 10 Dec 2026 07:38:48 +0000
Message-ID: <600204.patch.18771eb23f40@nixpkgs.nixlore.dev>
In-Reply-To: <600204@nixpkgs.nixlore.dev>
References: <600204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600204/commits/18771eb23f408a4a56e9239b37acb47d9997e2bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbitcoin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rb/rbitcoin/package.nix b/pkgs/by-name/rb/rbitcoin/package.nix
index ee9bbcdadc2f..478e024cd500 100644
--- a/pkgs/by-name/rb/rbitcoin/package.nix
+++ b/pkgs/by-name/rb/rbitcoin/package.nix
@@ -10,16 +10,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "rbitcoin";
-  version = "0.10.0";
+  version = "0.10.2";
 
   src = fetchFromGitHub {
     owner = "rbitcoin-org";
     repo = "rbitcoin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lWajvB0BozA+ww28sB38ov0vAyxR1ocLlJu90u9JBas=";
+    hash = "sha256-blgRST8Q/HkdwHSfv/sRcJY2Xnc5qOuSgEjhdetnlTA=";
   };
 
-  cargoHash = "sha256-o4fIoC8X+mGAtsmkUyONxWIaGUWgxfgUmTZfpCboifg=";
+  cargoHash = "sha256-DGvItANF6R6hvnh2kgp8q+YvZhl7i/ccGqyS0ESdP48=";
 
   cargoBuildFlags = [
     "-p"
