From: "Alistair Grant" <alistairgrant@fastmail.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glamoroustoolkit: 1.1.32 -> 1.1.47
Date: Mon, 17 Nov 2025 09:48:01 +0000
Message-ID: <462532.patch.8330f5c9ef08@nixpkgs.nixlore.dev>
In-Reply-To: <462532@nixpkgs.nixlore.dev>
References: <462532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462532/commits/8330f5c9ef08b5427482554ec8bea8cce79b71f3
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glamoroustoolkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
index f79895b5ffbe..11aec019f8e3 100644
--- a/pkgs/by-name/gl/glamoroustoolkit/package.nix
+++ b/pkgs/by-name/gl/glamoroustoolkit/package.nix
@@ -36,12 +36,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "glamoroustoolkit";
-  version = "1.1.32";
+  version = "1.1.47";
 
   src = fetchzip {
     url = "https://github.com/feenkcom/gtoolkit-vm/releases/download/v${finalAttrs.version}/GlamorousToolkit-x86_64-unknown-linux-gnu.zip";
     stripRoot = false;
-    hash = "sha256-uZrq4RM50NcQPHFFfqIRBJ/rq/I09D8WxKz3/xqpOEI=";
+    hash = "sha256-iMMl99qrcAxSX0ReonSjtY6oDTmDwug8TDXngUTngfQ=";
   };
 
   nativeBuildInputs = [
