From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefisettings: 0-unstable-2026-10-24 -> 0.1.6-unstable-2026-11-05
Date: Mon, 09 Nov 2026 17:47:24 +0000
Message-ID: <585605.patch.956c5dae0c2a@nixpkgs.nixlore.dev>
In-Reply-To: <585605@nixpkgs.nixlore.dev>
References: <585605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585605/commits/956c5dae0c2a48094f513e4aae7473bb818df7b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/uefisettings/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ue/uefisettings/package.nix b/pkgs/by-name/ue/uefisettings/package.nix
index 111938ed04f4..f1f933fd49b3 100644
--- a/pkgs/by-name/ue/uefisettings/package.nix
+++ b/pkgs/by-name/ue/uefisettings/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage {
   pname = "uefisettings";
-  version = "0-unstable-2026-10-24";
+  version = "0.1.6-unstable-2026-11-05";
 
   src = fetchFromGitHub {
     owner = "linuxboot";
     repo = "uefisettings";
-    rev = "9622a6aaecfab83392e9776060e09f09ca7cafce";
-    hash = "sha256-vR+LcwrLSY8+/Sw1CGPjzzUtLSPD1TqZebQPlNuXKMs=";
+    rev = "51b4472c8b6d0bcbaafe248a6fb267bd4d01ff07";
+    hash = "sha256-LOx5KJIoP8NHVPq5B9QgiaiJUXjpcCkoSgcmBbgWvRE=";
   };
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
 
-  cargoHash = "sha256-t45qw4VZ002qsiwlZ/kkdqiiGypKeWQMIRtkXTTK73k=";
+  cargoHash = "sha256-BBZWF069TH06J9c6imYlNEeef2hGlv0qAdIKojAdYCs=";
 
   checkFlags = [
     # Expects filesystem access to /proc and rootfs
