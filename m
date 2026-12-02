From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsender: 1.6.5 -> 1.6.6
Date: Wed, 02 Dec 2026 22:30:23 +0000
Message-ID: <596835.patch.6e5e9fe69898@nixpkgs.nixlore.dev>
In-Reply-To: <596835@nixpkgs.nixlore.dev>
References: <596835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596835/commits/6e5e9fe69898b17c1d93bb822ff27c2262ab1b87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsender/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsender/package.nix b/pkgs/by-name/gs/gsender/package.nix
index 6f6a51d913a8..b048087afa28 100644
--- a/pkgs/by-name/gs/gsender/package.nix
+++ b/pkgs/by-name/gs/gsender/package.nix
@@ -5,12 +5,12 @@
 }:
 
 appimageTools.wrapType2 (finalAttrs: {
-  version = "1.6.5";
+  version = "1.6.6";
   pname = "gsender";
 
   src = fetchurl {
     url = "https://github.com/Sienci-Labs/gsender/releases/download/v${finalAttrs.version}/gSender-${finalAttrs.version}-Linux-Intel-64Bit.AppImage";
-    hash = "sha256-TyNpwJWdY8NO0BHznrsTPu/EbOh73Jih4BhkN8S7xZY=";
+    hash = "sha256-30/wMsE5tOK6nFXnFXIkO50Zzp1InJwqdknpsNTThMU=";
   };
 
   extraInstallCommands = ''
