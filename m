From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libbass: 2.4.17 -> 2.4.18.3
Date: Wed, 15 Oct 2025 11:48:04 +0000
Message-ID: <452226.patch.a29abda36144@nixpkgs.nixlore.dev>
In-Reply-To: <452226@nixpkgs.nixlore.dev>
References: <452226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452226/commits/a29abda361443b767718fd2cc214f5f8660a68f0
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/libbass/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
index 58f59efefcda..3b91ca1023c7 100644
--- a/pkgs/development/libraries/audio/libbass/default.nix
+++ b/pkgs/development/libraries/audio/libbass/default.nix
@@ -15,16 +15,16 @@
 let
   allBass = {
     bass = {
-      h = "bass.h";
-      version = "2.4.17";
+      h = "c/bass.h";
+      version = "2.4.18.3";
       so = {
         i686_linux = "libs/x86/libbass.so";
         x86_64-linux = "libs/x86_64/libbass.so";
         armv7l-linux = "libs/armhf/libbass.so";
         aarch64-linux = "libs/aarch64/libbass.so";
       };
-      url = "https://web.archive.org/web/20240501180538/http://www.un4seen.com/files/bass24-linux.zip";
-      hash = "sha256-/JAlvtZtnzuzZjWy3n1WT8Q5ZVLO0BJJAJT7/dELS3o=";
+      url = "https://web.archive.org/web/20251222154947/https://www.un4seen.com/files/bass24-linux.zip";
+      hash = "sha256-3iZk+9MaGn7vTbSNprjChICMXhk8Pu4hWHIR3peGkXI=";
     };
 
     bass_fx = {
