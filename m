From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.rtl8189fs: 2025-05-04 -> 2025-09-26
Date: Fri, 14 Nov 2025 01:33:45 +0000
Message-ID: <461431.patch.b48d18257cda@nixpkgs.nixlore.dev>
In-Reply-To: <461431@nixpkgs.nixlore.dev>
References: <461431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461431/commits/b48d18257cda8d947b3c5cb6c58b8cc2a124874c
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jwrdegoede/rtl8189ES_linux/compare/06e89edce6817616d963414825dccf87094a7e54%E2%80%A6876e627a5b6a8021700391b4249a4a31edfebe5c

- This update adds fixes for Linux kernel versions 6.16.y and 6.17.y.
---
 pkgs/os-specific/linux/rtl8189fs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8189fs/default.nix b/pkgs/os-specific/linux/rtl8189fs/default.nix
index c64ab3513bbd..4f7a2dc6f546 100644
--- a/pkgs/os-specific/linux/rtl8189fs/default.nix
+++ b/pkgs/os-specific/linux/rtl8189fs/default.nix
@@ -8,13 +8,13 @@
 # rtl8189fs is a branch of the rtl8189es driver
 rtl8189es.overrideAttrs (drv: rec {
   name = "rtl8189fs-${kernel.version}-${version}";
-  version = "2025-05-04";
+  version = "2025-09-26";
 
   src = fetchFromGitHub {
     owner = "jwrdegoede";
     repo = "rtl8189ES_linux";
-    rev = "06e89edce6817616d963414825dccf87094a7e54";
-    sha256 = "sha256-W+gBpK17PmF8BdmBoUHPX7hZoSNOyGe3W1NypR8bc6A=";
+    rev = "876e627a5b6a8021700391b4249a4a31edfebe5c";
+    hash = "sha256-3v40I09TDGWdpllS3WfshPkXbT5Q2pWMTalHLUlU3lU=";
   };
 
   meta = with lib; {
