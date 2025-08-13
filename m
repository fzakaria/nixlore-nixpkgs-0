From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crush: 0.5.0 -> 0.6.0
Date: Wed, 13 Aug 2025 21:31:57 +0000
Message-ID: <433495.patch.3d1c280b1628@nixpkgs.nixlore.dev>
In-Reply-To: <433495@nixpkgs.nixlore.dev>
References: <433495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433495/commits/3d1c280b16285c289adbedc3793eb9292b85318b
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crush/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
index d7578f1aaffc..f1634161e9c7 100644
--- a/pkgs/by-name/cr/crush/package.nix
+++ b/pkgs/by-name/cr/crush/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "crush";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "crush";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u2w19Xmcm3cx/B8QRNGaP2qeg+Cif/L92RNlJav6H3w=";
+    hash = "sha256-ghG0PCybFSnBPTdDUwt1Ul6+wsUfocRhU9r2DUN/Bis=";
   };
 
-  vendorHash = "sha256-H92TgZoWdYQ863AAb2116zJtmgkKXh2hRoEBRcn5zeA=";
+  vendorHash = "sha256-4tEuWahaWIFmwQ4DdPaJHx4gqWy2/yUoq4s+euBIRWA=";
 
   # rename TestMain to prevent it from running, as it panics in the sandbox.
   postPatch = ''
