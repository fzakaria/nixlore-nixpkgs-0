From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libbass_fx: 2.4.12.1 -> 2.4.12.6
Date: Wed, 15 Oct 2025 11:48:05 +0000
Message-ID: <452226.patch.d8db65d457cf@nixpkgs.nixlore.dev>
In-Reply-To: <452226@nixpkgs.nixlore.dev>
References: <452226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452226/commits/d8db65d457cf7bc760c64c3e3f9c397321ebbe39
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/libbass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
index 3b91ca1023c7..48a1c8bffb62 100644
--- a/pkgs/development/libraries/audio/libbass/default.nix
+++ b/pkgs/development/libraries/audio/libbass/default.nix
@@ -29,14 +29,14 @@ let
 
     bass_fx = {
       h = "C/bass_fx.h";
-      version = "2.4.12.1";
+      version = "2.4.12.6";
       so = {
         i686_linux = "libs/x86/libbass_fx.so";
         x86_64-linux = "libs/x86_64/libbass_fx.so";
         armv7l-linux = "libs/armhf/libbass_fx.so";
         aarch64-linux = "libs/aarch64/libbass_fx.so";
       };
-      url = "https://web.archive.org/web/20240926184106/https://www.un4seen.com/files/z/0/bass_fx24-linux.zip";
+      url = "https://web.archive.org/web/20250627192213/https://www.un4seen.com/files/z/0/bass_fx24-linux.zip";
       hash = "sha256-Hul2ELwnaDV8TDRMDXoFisle31GATDkf3PdkR2K9QTs=";
     };
 
