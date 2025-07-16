From: "zen" <tuxing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nomachine-client: 8.13.1 -> 9.1.24
Date: Wed, 16 Jul 2025 19:14:09 +0000
Message-ID: <425882.patch.9be36806391f@nixpkgs.nixlore.dev>
In-Reply-To: <425882@nixpkgs.nixlore.dev>
References: <425882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425882/commits/9be36806391f1801dd1de6e8f9832dac37b8ca0e
X-GitHub-Login: tuxing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomachine-client/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/no/nomachine-client/package.nix b/pkgs/by-name/no/nomachine-client/package.nix
index 3db6002bf042..b1c361007da9 100644
--- a/pkgs/by-name/no/nomachine-client/package.nix
+++ b/pkgs/by-name/no/nomachine-client/package.nix
@@ -9,10 +9,10 @@
   libpulseaudio,
 }:
 let
-  versionMajor = "9.0";
-  versionMinor = "188";
-  versionBuild_x86_64 = "11";
-  versionBuild_i686 = "11";
+  versionMajor = "9.1";
+  versionMinor = "24";
+  versionBuild_x86_64 = "6";
+  versionBuild_i686 = "6";
 in
 stdenv.mkDerivation rec {
   pname = "nomachine-client";
@@ -22,12 +22,12 @@ stdenv.mkDerivation rec {
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_x86_64}_x86_64.tar.gz";
-        sha256 = "sha256-+p8gSHqP6HTcrw0sMsD5WIPliiYzyQOUAF3lLABDmdA=";
+        sha256 = "sha256-y5w2kcs0KEiYwFyglRgLIFYgqnmHATF6/Y8zm9aDnx8=";
       }
     else if stdenv.hostPlatform.system == "i686-linux" then
       fetchurl {
         url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_i686}_i686.tar.gz";
-        sha256 = "sha256-kibteY8UR32w6n3rfRagc+uvrZIifxP16BCB6AwJY08=";
+        sha256 = "sha256-60GobS5cOKfsnx8prm5oOYHTcw5iNIFHqfeBMAYFXns=";
       }
     else
       throw "NoMachine client is not supported on ${stdenv.hostPlatform.system}";
