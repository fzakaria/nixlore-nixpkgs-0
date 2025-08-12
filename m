From: "iqubic" <avi.caspe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archipelago: 0.6.2 -> 0.6.3
Date: Tue, 12 Aug 2025 01:39:45 +0000
Message-ID: <432968.patch.fd964e5cee0b@nixpkgs.nixlore.dev>
In-Reply-To: <432968@nixpkgs.nixlore.dev>
References: <432968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432968/commits/fd964e5cee0b0ca8acab7bb79d77a97a3bbb0ac5
X-GitHub-Login: IQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archipelago/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
index e0cd0fcaac95..995cc280bb6d 100644
--- a/pkgs/by-name/ar/archipelago/package.nix
+++ b/pkgs/by-name/ar/archipelago/package.nix
@@ -7,10 +7,10 @@
 }:
 let
   pname = "archipelago";
-  version = "0.6.2";
+  version = "0.6.3";
   src = fetchurl {
     url = "https://github.com/ArchipelagoMW/Archipelago/releases/download/${version}/Archipelago_${version}_linux-x86_64.AppImage";
-    hash = "sha256-DdlfHb8iTCfTGGBUYQeELYh2NF/2GcamtuJzeYb2A5M=";
+    hash = "sha256-PetlGYsdhyvThIFqy+7wbPLAXDcgN2Kcl2WF3rta8PA=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
