From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefisettings: 0-unstable-2026-10-02 -> 0-unstable-2026-10-13
Date: Fri, 16 Oct 2026 12:37:52 +0000
Message-ID: <574826.patch.af7bc2deb372@nixpkgs.nixlore.dev>
In-Reply-To: <574826@nixpkgs.nixlore.dev>
References: <574826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574826/commits/af7bc2deb3721a948e714818b393e2f912d5c47d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/uefisettings/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ue/uefisettings/package.nix b/pkgs/by-name/ue/uefisettings/package.nix
index d920d23b6879..ce39957e8afc 100644
--- a/pkgs/by-name/ue/uefisettings/package.nix
+++ b/pkgs/by-name/ue/uefisettings/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage {
   pname = "uefisettings";
-  version = "0-unstable-2026-10-02";
+  version = "0-unstable-2026-10-13";
 
   src = fetchFromGitHub {
     owner = "linuxboot";
     repo = "uefisettings";
-    rev = "bfd6e9c74719ce26a2f6c8cc5be8913b62dac3cb";
-    hash = "sha256-kcVwK8kOlT/9OcL+6BBhn7wDCtrySo42BAIQu5EUP+U=";
+    rev = "a568f5420894ec4884ffce84d8e377aaf83f0639";
+    hash = "sha256-boRqHFU/UpNdFgHIoRTIlx79rMapZ8RGcuqGFNysXKI=";
   };
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
 
-  cargoHash = "sha256-qxWC/OmHwsdLa4CefrJIJD6AEBx19zyQNrSAE+lX6uU=";
+  cargoHash = "sha256-6aCCOyHuyp/cZXOZZnmDTcw+rB8bfcUNg/uhjEWfFPM=";
 
   checkFlags = [
     # Expects filesystem access to /proc and rootfs
