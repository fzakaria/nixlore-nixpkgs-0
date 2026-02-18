From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wshowkeys: update to repparw fork
Date: Wed, 18 Feb 2026 18:57:31 +0000
Message-ID: <491839.patch.f22e695075b8@nixpkgs.nixlore.dev>
In-Reply-To: <491839@nixpkgs.nixlore.dev>
References: <491839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491839/commits/f22e695075b84be3fce7af1c5f93c4daa6809218
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original ammgws/wshowkeys repository has gone unmaintained.
This updates the package to use the maintained fork at repparw/wshowkeys.

Signed-off-by: Ulises Britos <ubritos@gmail.com>
Assisted-by: ChatGPT (GPT-6)
---
 pkgs/by-name/ws/wshowkeys/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ws/wshowkeys/package.nix b/pkgs/by-name/ws/wshowkeys/package.nix
index bf7ed333bb4c..1aa5a4dcf41d 100644
--- a/pkgs/by-name/ws/wshowkeys/package.nix
+++ b/pkgs/by-name/ws/wshowkeys/package.nix
@@ -19,10 +19,10 @@ stdenv.mkDerivation {
   version = "2021-08-01";
 
   src = fetchFromGitHub {
-    owner = "ammgws";
+    owner = "repparw";
     repo = "wshowkeys";
-    rev = "e8bfc78f08ebdd1316daae59ecc77e62bba68b2b";
-    hash = "sha256-/HvNCQWsXOJZeCxHWmsLlbBDhBzF7XP/SPLdDiWMDC4=";
+    rev = "27cedb85628051969ea6a96bf83d95d80c0c8955";
+    hash = "sha256-+CWHCajznhOq27CdV7QRknluy76faswbdngS26z87Ww=";
   };
 
   strictDeps = true;
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
       permissions are dropped after startup. The NixOS module provides such a
       setuid binary (use "programs.wshowkeys.enable = true;").
     '';
-    homepage = "https://github.com/ammgws/wshowkeys";
+    homepage = "https://github.com/repparw/wshowkeys";
     license = with lib.licenses; [
       gpl3Only
       mit
@@ -60,6 +60,7 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       berbiche
+      repparw
     ];
     mainProgram = "wshowkeys";
   };
