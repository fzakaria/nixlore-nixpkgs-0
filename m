From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statix: 0-unstable-2026-05-03 -> 0-unstable-2026-05-09
Date: Sun, 10 May 2026 15:58:54 +0000
Message-ID: <518736.patch.878f31c60ed2@nixpkgs.nixlore.dev>
In-Reply-To: <518736@nixpkgs.nixlore.dev>
References: <518736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518736/commits/878f31c60ed2ea1eba60800c4d725d10ae520035
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
index 509d4c3480d5..92b10f2647f1 100644
--- a/pkgs/by-name/st/statix/package.nix
+++ b/pkgs/by-name/st/statix/package.nix
@@ -8,13 +8,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "statix";
-  version = "0-unstable-2026-05-03";
+  version = "0-unstable-2026-05-09";
 
   src = fetchFromGitHub {
     owner = "molybdenumsoftware";
     repo = "statix";
-    rev = "91e28aa76179b5769e8eff7ff4b09464d0913f27";
-    hash = "sha256-JDCJ8fgIs5ZdYygQxlR63H/V4VyfmVMR4FleWwAl+AM=";
+    rev = "f61bc82c0c90569de508f0c71a6ba7f4aba9cca7";
+    hash = "sha256-4LtWT+BFSPaq5DXQPlZ+xVrW/osS9yhG5T0tEfSdczs=";
   };
 
   cargoHash = "sha256-lODAnIGw8MncMT5xicWORSbCChn2HQXENsOStJYHepQ=";
