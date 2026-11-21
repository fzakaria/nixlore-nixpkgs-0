From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsender: 1.6.4 -> 1.6.5
Date: Sat, 21 Nov 2026 01:13:48 +0000
Message-ID: <591114.patch.bf5c786448f1@nixpkgs.nixlore.dev>
In-Reply-To: <591114@nixpkgs.nixlore.dev>
References: <591114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591114/commits/bf5c786448f1374cc3f7d176d2a3e88712527d9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsender/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsender/package.nix b/pkgs/by-name/gs/gsender/package.nix
index 833a221124cb..6f6a51d913a8 100644
--- a/pkgs/by-name/gs/gsender/package.nix
+++ b/pkgs/by-name/gs/gsender/package.nix
@@ -5,12 +5,12 @@
 }:
 
 appimageTools.wrapType2 (finalAttrs: {
-  version = "1.6.4";
+  version = "1.6.5";
   pname = "gsender";
 
   src = fetchurl {
     url = "https://github.com/Sienci-Labs/gsender/releases/download/v${finalAttrs.version}/gSender-${finalAttrs.version}-Linux-Intel-64Bit.AppImage";
-    hash = "sha256-N8jAy5+2UPC7trtUF7kVztDA3aiFyHEAcyfcCobIRe4=";
+    hash = "sha256-TyNpwJWdY8NO0BHznrsTPu/EbOh73Jih4BhkN8S7xZY=";
   };
 
   extraInstallCommands = ''
