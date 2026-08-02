From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libbassmidi: 2.4.15.3 -> 2.4.16
Date: Sun, 02 Aug 2026 00:59:32 +0000
Message-ID: <548284.patch.9e195782d60a@nixpkgs.nixlore.dev>
In-Reply-To: <548284@nixpkgs.nixlore.dev>
References: <548284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548284/commits/9e195782d60ad6247ba960f80b27b2f9f53c18ef
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/audio/libbass/default.nix            | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
index 008cbe9c1628..020f7aa1f095 100644
--- a/pkgs/development/libraries/audio/libbass/default.nix
+++ b/pkgs/development/libraries/audio/libbass/default.nix
@@ -69,10 +69,10 @@ let
 
     bassmidi = {
       h = {
-        linux = "bassmidi.h";
-        darwin = "bassmidi.h";
+        linux = "c/bassmidi.h";
+        darwin = "c/bassmidi.h";
       };
-      version = "2.4.15.3";
+      version = "2.4.16";
       so = {
         i686_linux = "libs/x86/libbassmidi.so";
         x86_64-linux = "libs/x86_64/libbassmidi.so";
@@ -81,12 +81,12 @@ let
         aarch64-darwin = "libbassmidi.dylib";
       };
       url = {
-        linux = "https://web.archive.org/web/20240501180447/http://www.un4seen.com/files/bassmidi24-linux.zip";
-        darwin = "https://web.archive.org/web/20260318193855/https://www.un4seen.com/files/bassmidi24-osx.zip";
+        linux = "https://web.archive.org/web/20260801181155/https://www.un4seen.com/files/bassmidi24-linux.zip";
+        darwin = "https://web.archive.org/web/20260801180948/https://www.un4seen.com/files/bassmidi24-osx.zip";
       };
       hash = {
-        linux = "sha256-HrF1chhGk32bKN3jwal44Tz/ENGe/zORsrLPeGAv1OE=";
-        darwin = "sha256-Sqr83pSEv6hGGxgzEBLSg56sLR2QiPLazp0cmKz1vis=";
+        linux = "sha256-qNzY7ciG2Ld1n+hamcd6MOvuzOvmIIzVMbNLnmyd6HI=";
+        darwin = "sha256-gBVVtfmDxJ+bOylYIJLtwyEwKwD1u4YkN96HoBUot/c=";
       };
       buildInputs = [ libbass ];
     };
