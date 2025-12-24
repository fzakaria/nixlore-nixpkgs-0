From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpsd: 3.27 -> 3.27.2
Date: Wed, 24 Dec 2025 06:00:05 +0000
Message-ID: <473780.patch.077cb274dfe6@nixpkgs.nixlore.dev>
In-Reply-To: <473780@nixpkgs.nixlore.dev>
References: <473780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473780/commits/077cb274dfe6dfea4bcdccb17343194eb04d06e8
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.com/gpsd/gpsd/-/blob/release-3.27.2/NEWS
---
 pkgs/by-name/gp/gpsd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index 99de18c531dd..32273a388b1b 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -35,11 +35,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gpsd";
-  version = "3.27";
+  version = "3.27.2";
 
   src = fetchurl {
     url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-YZUpLdeRC+aMtwGNRRZig+rv0/nbl3P81umnjUnqyZk=";
+    sha256 = "sha256-67Zu2SAYt5zsiO+2DjWllpJe70ZQLPA9b/CupjbudGE=";
   };
 
   # TODO: render & install HTML documentation using asciidoctor
