From: "Daniel Laing" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sauce-connect: 5.5.3 -> 5.5.7
Date: Tue, 01 Dec 2026 16:34:15 +0000
Message-ID: <596170.patch.313648bb4223@nixpkgs.nixlore.dev>
In-Reply-To: <596170@nixpkgs.nixlore.dev>
References: <596170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596170/commits/313648bb4223771350de9bf87ab7dfbc1feaeffd
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sauce-connect/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sa/sauce-connect/package.nix b/pkgs/by-name/sa/sauce-connect/package.nix
index 00c05fc24583..3f03feaccfe6 100644
--- a/pkgs/by-name/sa/sauce-connect/package.nix
+++ b/pkgs/by-name/sa/sauce-connect/package.nix
@@ -9,21 +9,21 @@
 
 stdenv.mkDerivation rec {
   pname = "sauce-connect";
-  version = "5.5.3";
+  version = "5.5.7";
 
   passthru = {
     sources = {
       x86_64-linux = fetchurl {
         url = "https://saucelabs.com/downloads/sauce-connect/${version}/sauce-connect-${version}_linux.x86_64.tar.gz";
-        hash = "sha256-s71/6EA5H9Tp5FFDQZRnoWa1DVALhUnLnhMOEQOvqIs=";
+        hash = "sha256-nONHHSvgIxInHMNguUTVj/yo/jKsW8K4InSXDmk6Bpg=";
       };
       aarch64-linux = fetchurl {
         url = "https://saucelabs.com/downloads/sauce-connect/${version}/sauce-connect-${version}_linux.aarch64.tar.gz";
-        hash = "sha256-VZ+hBomcFzXs+iJ0mdnvAH1LBI3V497L9qE8Yn+jKpI=";
+        hash = "sha256-txxE9hZ53CnoPbP8Oi1xA7zf7mjAQRV5fAbpw6yX9fE=";
       };
       aarch64-darwin = fetchurl {
         url = "https://saucelabs.com/downloads/sauce-connect/${version}/sauce-connect-${version}_darwin.all.zip";
-        hash = "sha256-O0ixRKJiwlTPuGSDVX2AR01pZBFWPWmyqQxMEr7X4zk=";
+        hash = "sha256-Gd36I2NipLdw/u4Y8Xpk32Jh+1uHpErFXBhbOt0rugw=";
       };
     };
     updateScript = ./update.sh;
