From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/29] vmTools: update Debian 13 to snapshot 20251217T203845Z
Date: Thu, 18 Dec 2025 06:22:50 +0000
Message-ID: <471901.patch.e327ca205502@nixpkgs.nixlore.dev>
In-Reply-To: <471901@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901/commits/e327ca205502b4987bdcf7e74e0dd9819f19b708
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index a1d0666a45a6..574533c044da 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1112,10 +1112,10 @@ let
       name = "debian-13.2-trixie-i386";
       fullName = "Debian 13.2 Trixie (i386)";
       packagesList = fetchurl {
-        url = "https://snapshot.debian.org/archive/debian/20251203T144617Z/dists/trixie/main/binary-i386/Packages.xz";
+        url = "https://snapshot.debian.org/archive/debian/20251217T203845Z/dists/trixie/main/binary-i386/Packages.xz";
         hash = "sha256-9zozvFZoWiv3wNe9rb+kPwSOgc5G5f4zmNpdoet5A78=";
       };
-      urlPrefix = "https://snapshot.debian.org/archive/debian/20251203T144617Z";
+      urlPrefix = "https://snapshot.debian.org/archive/debian/20251217T203845Z";
       packages = commonDebianPackages;
     };
 
@@ -1123,10 +1123,10 @@ let
       name = "debian-13.2-trixie-amd64";
       fullName = "Debian 13.2 Trixie (amd64)";
       packagesList = fetchurl {
-        url = "https://snapshot.debian.org/archive/debian/20251203T144617Z/dists/trixie/main/binary-amd64/Packages.xz";
+        url = "https://snapshot.debian.org/archive/debian/20251217T203845Z/dists/trixie/main/binary-amd64/Packages.xz";
         hash = "sha256-g7f+tKljUXAC4gxJfzSC8+j0GbiwRZjonv25tYuvxtU=";
       };
-      urlPrefix = "https://snapshot.debian.org/archive/debian/20251203T144617Z";
+      urlPrefix = "https://snapshot.debian.org/archive/debian/20251217T203845Z";
       packages = commonDebianPackages;
     };
   };
