From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpsd: 3.27.3 -> 3.27.5
Date: Mon, 19 Jan 2026 00:01:32 +0000
Message-ID: <481472.patch.de0cbdeeb85f@nixpkgs.nixlore.dev>
In-Reply-To: <481472@nixpkgs.nixlore.dev>
References: <481472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481472/commits/de0cbdeeb85f548b432186ba81b9b64aa5853811
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/gpsd/gpsd/-/blob/release-3.27.5/NEWS
---
 pkgs/by-name/gp/gpsd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index 028ab4931ba9..0171cedc5578 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -35,11 +35,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gpsd";
-  version = "3.27.3";
+  version = "3.27.5";
 
   src = fetchurl {
     url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-pNhbZ3l1Iq6GEZWLX9oLtn5JIa/ia9U+HS/wpBWNrMs=";
+    sha256 = "sha256-QJhz9QSEYu8axBOlGrNcqotQsxvmKzNHvuHMKZTnxkk=";
   };
 
   # TODO: render & install HTML documentation using asciidoctor
