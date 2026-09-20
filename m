From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sof-firmware: 2025.12.2 -> 2026.09.2
Date: Sun, 20 Sep 2026 00:32:04 +0000
Message-ID: <565086.patch.92e882723596@nixpkgs.nixlore.dev>
In-Reply-To: <565086@nixpkgs.nixlore.dev>
References: <565086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565086/commits/92e8827235961fbe2fbb9a75f8ce8f11abaf9f9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sof-firmware/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sof-firmware/package.nix b/pkgs/by-name/so/sof-firmware/package.nix
index beff94c715e4..f3b73ac59d01 100644
--- a/pkgs/by-name/so/sof-firmware/package.nix
+++ b/pkgs/by-name/so/sof-firmware/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sof-firmware";
-  version = "2025.12.2";
+  version = "2026.09.2";
 
   src = fetchurl {
     url = "https://github.com/thesofproject/sof-bin/releases/download/v${finalAttrs.version}/sof-bin-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Uz9j46bZTAnOBaeCZXtnX6aD/yB4fAl5Imz1Y+x59Rc=";
+    hash = "sha256-X3vDCytcHmsNpVoz/ETit/Vq6bBpUu3N5hT1Hva5Q+E=";
   };
 
   dontFixup = true; # binaries must not be stripped or patchelfed
