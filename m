From: "Andy Zhang" <1329212+zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keychron-udev-rules: 23-10-2025 -> 0-unstable-2026-01-07
Date: Thu, 08 Jan 2026 00:41:52 +0000
Message-ID: <477917.patch.0a5c1899fb5a@nixpkgs.nixlore.dev>
In-Reply-To: <477917@nixpkgs.nixlore.dev>
References: <477917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477917/commits/0a5c1899fb5a2d707ecf7a7626f167a39f498f87
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keychron-udev-rules/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keychron-udev-rules/package.nix b/pkgs/by-name/ke/keychron-udev-rules/package.nix
index 7731eba47b37..f1bb1ec46e08 100644
--- a/pkgs/by-name/ke/keychron-udev-rules/package.nix
+++ b/pkgs/by-name/ke/keychron-udev-rules/package.nix
@@ -6,7 +6,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "keychron-udev-rules";
-  version = "23-10-2025";
+  version = "0-unstable-2026-01-07";
 
   nativeBuildInputs = [ udevCheckHook ];
 
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Keychron Keyboard Udev Rules, fixes issues with keyboard detection on Linux";
+    description = "Keychron Keyboard Udev Rules, fixes issues with keyboard detection on Linux & permissions on Keychron Launcher";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ kruziikrel13 ];
