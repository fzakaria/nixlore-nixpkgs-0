From: "zen" <tuxing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nomachine-client: 8.13.1 -> 9.0.188
Date: Wed, 16 Jul 2025 19:14:08 +0000
Message-ID: <425882.patch.4072bb791d36@nixpkgs.nixlore.dev>
In-Reply-To: <425882@nixpkgs.nixlore.dev>
References: <425882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425882/commits/4072bb791d36f387afb801706fbea96fb04a3763
X-GitHub-Login: tuxing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomachine-client/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/no/nomachine-client/package.nix b/pkgs/by-name/no/nomachine-client/package.nix
index a99a102f6170..3db6002bf042 100644
--- a/pkgs/by-name/no/nomachine-client/package.nix
+++ b/pkgs/by-name/no/nomachine-client/package.nix
@@ -9,10 +9,10 @@
   libpulseaudio,
 }:
 let
-  versionMajor = "8.13";
-  versionMinor = "1";
-  versionBuild_x86_64 = "1";
-  versionBuild_i686 = "1";
+  versionMajor = "9.0";
+  versionMinor = "188";
+  versionBuild_x86_64 = "11";
+  versionBuild_i686 = "11";
 in
 stdenv.mkDerivation rec {
   pname = "nomachine-client";
@@ -22,12 +22,12 @@ stdenv.mkDerivation rec {
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_x86_64}_x86_64.tar.gz";
-        sha256 = "sha256-8rxlxdtGU8avpvYJr+bpnsy5v91sqtlij/MCGWrcanY=";
+        sha256 = "sha256-+p8gSHqP6HTcrw0sMsD5WIPliiYzyQOUAF3lLABDmdA=";
       }
     else if stdenv.hostPlatform.system == "i686-linux" then
       fetchurl {
         url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_i686}_i686.tar.gz";
-        sha256 = "sha256-Ekyxc4wODjqWhp0aINhaPGLy9lh6Rt9AmxIt1ulE8Go=";
+        sha256 = "sha256-kibteY8UR32w6n3rfRagc+uvrZIifxP16BCB6AwJY08=";
       }
     else
       throw "NoMachine client is not supported on ${stdenv.hostPlatform.system}";
