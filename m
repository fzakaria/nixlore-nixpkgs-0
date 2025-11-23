From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] homeD
Date: Sun, 23 Nov 2025 23:19:02 +0000
Message-ID: <464410.patch.fd15d5fc1163@nixpkgs.nixlore.dev>
In-Reply-To: <464410@nixpkgs.nixlore.dev>
References: <464410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464410/commits/fd15d5fc11632aba3456ea2b939731348ad1aa04
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daemon/package.nix            | 1 +
 pkgs/by-name/de/debian-devscripts/package.nix | 1 +
 pkgs/by-name/de/depotdownloader/package.nix   | 1 +
 pkgs/by-name/di/disnixos/package.nix          | 1 +
 pkgs/by-name/dn/dnsviz/package.nix            | 1 +
 pkgs/by-name/do/dosemu_fonts/package.nix      | 1 +
 pkgs/by-name/dr/drone-cli/package.nix         | 1 +
 pkgs/by-name/dy/dydisnix/package.nix          | 1 +
 8 files changed, 8 insertions(+)

diff --git a/pkgs/by-name/da/daemon/package.nix b/pkgs/by-name/da/daemon/package.nix
index 3a323e12f277..6e3739e0afc5 100644
--- a/pkgs/by-name/da/daemon/package.nix
+++ b/pkgs/by-name/da/daemon/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
       writing daemons in languages other than C, C++ or Perl (e.g. /bin/sh,
       Java).
     '';
+    homepage = "https://libslack.org/daemon/";
     license = licenses.gpl2Plus;
     maintainers = [ maintainers.sander ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/de/debian-devscripts/package.nix b/pkgs/by-name/de/debian-devscripts/package.nix
index 5fb6d5906758..f2cf96a1321f 100644
--- a/pkgs/by-name/de/debian-devscripts/package.nix
+++ b/pkgs/by-name/de/debian-devscripts/package.nix
@@ -145,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Debian package maintenance scripts";
+    homepage = "https://salsa.debian.org/debian/devscripts";
     license = lib.licenses.free; # Mix of public domain, Artistic+GPL, GPL1+, GPL2+, GPL3+, and GPL2-only... TODO
     maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/de/depotdownloader/package.nix b/pkgs/by-name/de/depotdownloader/package.nix
index bd5e7010be7c..43768226ed97 100644
--- a/pkgs/by-name/de/depotdownloader/package.nix
+++ b/pkgs/by-name/de/depotdownloader/package.nix
@@ -25,6 +25,7 @@ buildDotnetModule rec {
 
   meta = {
     description = "Steam depot downloader utilizing the SteamKit2 library";
+    homepage = "https://github.com/SteamRE/DepotDownloader";
     changelog = "https://github.com/SteamRE/DepotDownloader/releases/tag/DepotDownloader_${version}";
     license = lib.licenses.gpl2Only;
     maintainers = [ lib.maintainers.babbaj ];
diff --git a/pkgs/by-name/di/disnixos/package.nix b/pkgs/by-name/di/disnixos/package.nix
index 23efd2ecf659..3b18df49253e 100644
--- a/pkgs/by-name/di/disnixos/package.nix
+++ b/pkgs/by-name/di/disnixos/package.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Provides complementary NixOS infrastructure deployment to Disnix";
+    homepage = "https://github.com/svanderburg/disnixos";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ lib.maintainers.sander ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/dn/dnsviz/package.nix b/pkgs/by-name/dn/dnsviz/package.nix
index ffc23789d370..7f0bc69068a3 100644
--- a/pkgs/by-name/dn/dnsviz/package.nix
+++ b/pkgs/by-name/dn/dnsviz/package.nix
@@ -43,6 +43,7 @@ python3Packages.buildPythonApplication rec {
 
   meta = {
     description = "Tool suite for analyzing and visualizing DNS and DNSSEC behavior";
+    homepage = "https://github.com/dnsviz/dnsviz";
     mainProgram = "dnsviz";
     longDescription = ''
       DNSViz is a tool suite for analysis and visualization of Domain Name System (DNS) behavior,
diff --git a/pkgs/by-name/do/dosemu_fonts/package.nix b/pkgs/by-name/do/dosemu_fonts/package.nix
index 8b568e3efd6c..8f544b6a85a6 100644
--- a/pkgs/by-name/do/dosemu_fonts/package.nix
+++ b/pkgs/by-name/do/dosemu_fonts/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Various fonts from the DOSEmu project";
+    homepage = "https://dosemu.sourceforge.net/";
     license = lib.licenses.gpl2Only;
   };
 }
diff --git a/pkgs/by-name/dr/drone-cli/package.nix b/pkgs/by-name/dr/drone-cli/package.nix
index 36b42718c186..385c01bd534d 100644
--- a/pkgs/by-name/dr/drone-cli/package.nix
+++ b/pkgs/by-name/dr/drone-cli/package.nix
@@ -28,6 +28,7 @@ buildGoModule rec {
 
   meta = with lib; {
     mainProgram = "drone";
+    homepage = "https://drone.io";
     maintainers = with maintainers; [ techknowlogick ];
     license = licenses.asl20;
     description = "Command line client for the Drone continuous integration server";
diff --git a/pkgs/by-name/dy/dydisnix/package.nix b/pkgs/by-name/dy/dydisnix/package.nix
index 88ed04017393..3fdd9bb9d350 100644
--- a/pkgs/by-name/dy/dydisnix/package.nix
+++ b/pkgs/by-name/dy/dydisnix/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation {
     longDescription = ''
       Dynamic Disnix is a (very experimental!) prototype extension framework for Disnix supporting dynamic (re)deployment of service-oriented systems.
     '';
+    homepage = "https://github.com/svanderburg/dydisnix";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ lib.maintainers.tomberek ];
     platforms = lib.platforms.unix;
