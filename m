From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-firmware: set sourceProvenance
Date: Wed, 19 Nov 2025 13:31:55 +0000
Message-ID: <463187.patch.0e261162b414@nixpkgs.nixlore.dev>
In-Reply-To: <463187@nixpkgs.nixlore.dev>
References: <463187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463187/commits/0e261162b4142cbc8f29bb1c6de4a76e0508a7f0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-firmware/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/al/alsa-firmware/package.nix b/pkgs/by-name/al/alsa-firmware/package.nix
index 9950b4933b0e..aeff48495bdb 100644
--- a/pkgs/by-name/al/alsa-firmware/package.nix
+++ b/pkgs/by-name/al/alsa-firmware/package.nix
@@ -58,5 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
+    sourceProvenance = with lib.sourceTypes; [
+      binaryFirmware
+      fromSource
+    ];
   };
 })
