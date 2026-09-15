From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl8188eus-aircrack: 2026-06-22 -> 2026-08-18
Date: Tue, 15 Sep 2026 14:57:17 +0000
Message-ID: <563604.patch.4cae299800b2@nixpkgs.nixlore.dev>
In-Reply-To: <563604@nixpkgs.nixlore.dev>
References: <563604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563604/commits/4cae299800b21817ac674ace7cd4e6b692bdefe3
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
index 98cbbfb295de..feb2604e0746 100644
--- a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
+++ b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "rtl8188eus-aircrack";
-  version = "${kernel.version}-unstable-2026-06-22";
+  version = "${kernel.version}-unstable-2026-08-18";
 
   src = fetchFromGitHub {
     owner = "gglluukk";
     repo = "rtl8188eus";
-    rev = "cbeae98cb423378dfd5e5efb63290fe43a6ed965";
-    hash = "sha256-wiWG0ndtQML/h88alNyQOX64krpJOf56HyB8LW5dYbA=";
+    rev = "f48878a7a66b1281e6eab0cf2b55e7149510daf2";
+    hash = "sha256-uothRY0G4FFKYDDhzoHTWnlLcuULBNWOz22Bps7yujw=";
   };
 
   prePatch = ''
