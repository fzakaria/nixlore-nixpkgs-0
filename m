From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monkeys-audio: 13.50 -> 13.60
Date: Thu, 10 Dec 2026 14:37:02 +0000
Message-ID: <600362.patch.0f948ae5c5b1@nixpkgs.nixlore.dev>
In-Reply-To: <600362@nixpkgs.nixlore.dev>
References: <600362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600362/commits/0f948ae5c5b1e039626a2404d774b08a0ad44ccb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210143702.V9Fl5k9lV69n5yQrPCDg_0ud3OdBrtlTg1M4dzDfmPg@z>

---
 pkgs/by-name/mo/monkeys-audio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monkeys-audio/package.nix b/pkgs/by-name/mo/monkeys-audio/package.nix
index 5b2576e5856f..10974d7d7a59 100644
--- a/pkgs/by-name/mo/monkeys-audio/package.nix
+++ b/pkgs/by-name/mo/monkeys-audio/package.nix
@@ -6,12 +6,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "13.50";
+  version = "13.60";
   pname = "monkeys-audio";
 
   src = fetchzip {
     url = "https://monkeysaudio.com/files/MAC_${builtins.concatStringsSep "" (lib.strings.splitString "." finalAttrs.version)}_SDK.zip";
-    hash = "sha256-URaGsDbiwRu0JHiG4YuDzNLTDeH5CTJi7wGqjhFn4+s=";
+    hash = "sha256-q6cIdLGGDaw4Re4ZwyGCWt3A7rBUfEVuH+V7n1xnbkw=";
     stripRoot = false;
   };
 
