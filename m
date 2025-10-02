From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nrf-command-line-tools: use headless variant of jlink
Date: Thu, 02 Oct 2025 01:07:07 +0000
Message-ID: <447868.patch.3079392b5fe6@nixpkgs.nixlore.dev>
In-Reply-To: <447868@nixpkgs.nixlore.dev>
References: <447868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447868/commits/3079392b5fe626239cf52b774a105981b1d5ea7c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrf-command-line-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nr/nrf-command-line-tools/package.nix b/pkgs/by-name/nr/nrf-command-line-tools/package.nix
index f4b1bec1f78e..dd393147de82 100644
--- a/pkgs/by-name/nr/nrf-command-line-tools/package.nix
+++ b/pkgs/by-name/nr/nrf-command-line-tools/package.nix
@@ -5,7 +5,7 @@
   autoPatchelfHook,
   udev,
   libusb1,
-  segger-jlink,
+  segger-jlink-headless,
 }:
 
 let
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
   };
 
   runtimeDependencies = [
-    segger-jlink
+    segger-jlink-headless
   ];
 
   nativeBuildInputs = [
