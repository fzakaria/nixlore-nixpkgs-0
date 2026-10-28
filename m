From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefisettings: 0-unstable-2026-10-13 -> 0-unstable-2026-10-24
Date: Wed, 28 Oct 2026 16:08:54 +0000
Message-ID: <580110.patch.b9537371b0c3@nixpkgs.nixlore.dev>
In-Reply-To: <580110@nixpkgs.nixlore.dev>
References: <580110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580110/commits/b9537371b0c33ca92e12f247c17c2b6b61f99009
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/uefisettings/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ue/uefisettings/package.nix b/pkgs/by-name/ue/uefisettings/package.nix
index ce39957e8afc..111938ed04f4 100644
--- a/pkgs/by-name/ue/uefisettings/package.nix
+++ b/pkgs/by-name/ue/uefisettings/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage {
   pname = "uefisettings";
-  version = "0-unstable-2026-10-13";
+  version = "0-unstable-2026-10-24";
 
   src = fetchFromGitHub {
     owner = "linuxboot";
     repo = "uefisettings";
-    rev = "a568f5420894ec4884ffce84d8e377aaf83f0639";
-    hash = "sha256-boRqHFU/UpNdFgHIoRTIlx79rMapZ8RGcuqGFNysXKI=";
+    rev = "9622a6aaecfab83392e9776060e09f09ca7cafce";
+    hash = "sha256-vR+LcwrLSY8+/Sw1CGPjzzUtLSPD1TqZebQPlNuXKMs=";
   };
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
 
-  cargoHash = "sha256-6aCCOyHuyp/cZXOZZnmDTcw+rB8bfcUNg/uhjEWfFPM=";
+  cargoHash = "sha256-t45qw4VZ002qsiwlZ/kkdqiiGypKeWQMIRtkXTTK73k=";
 
   checkFlags = [
     # Expects filesystem access to /proc and rootfs
