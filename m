From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evhz: fix version, license
Date: Tue, 28 Jul 2026 00:32:02 +0000
Message-ID: <546499.patch.7549d27f6a06@nixpkgs.nixlore.dev>
In-Reply-To: <546499@nixpkgs.nixlore.dev>
References: <546499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546499/commits/7549d27f6a06890de810de7cb04ab2b0a2af779f
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evhz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/evhz/package.nix b/pkgs/by-name/ev/evhz/package.nix
index 73402ef22935..94df256987e3 100644
--- a/pkgs/by-name/ev/evhz/package.nix
+++ b/pkgs/by-name/ev/evhz/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "evhz";
-  version = "unstable-2025-10-09";
+  version = "0-unstable-2025-10-09";
 
   src = fetchFromSourcehut {
     owner = "~iank";
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Show mouse refresh rate under linux + evdev";
     homepage = "https://git.sr.ht/~iank/evhz";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ Tungsten842 ];
     platforms = lib.platforms.linux;
     mainProgram = "evhz";
