From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emu2: fix version, license; modernize
Date: Thu, 30 Jul 2026 00:21:12 +0000
Message-ID: <547256.patch.626ecd5894ea@nixpkgs.nixlore.dev>
In-Reply-To: <547256@nixpkgs.nixlore.dev>
References: <547256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547256/commits/626ecd5894ea5372237141bbeccde624170eb551
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emu2/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emu2/package.nix b/pkgs/by-name/em/emu2/package.nix
index fe1b2ab461aa..047ea7d1a971 100644
--- a/pkgs/by-name/em/emu2/package.nix
+++ b/pkgs/by-name/em/emu2/package.nix
@@ -6,7 +6,10 @@
 
 stdenv.mkDerivation {
   pname = "emu2";
-  version = "0.pre+unstable=2021-09-22";
+  version = "2021.01-unstable-2021-09-22";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dmsc";
@@ -22,7 +25,7 @@ stdenv.mkDerivation {
     description = "Simple text-mode x86 + DOS emulator";
     platforms = lib.platforms.linux;
     maintainers = [ ];
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.gpl2Only;
     mainProgram = "emu2";
   };
 }
