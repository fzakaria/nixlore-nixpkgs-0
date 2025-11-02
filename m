From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calcurse: 4.8.1 -> 4.8.2
Date: Sun, 02 Nov 2025 09:44:40 +0000
Message-ID: <457746.patch.007a15fd10f1@nixpkgs.nixlore.dev>
In-Reply-To: <457746@nixpkgs.nixlore.dev>
References: <457746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457746/commits/007a15fd10f11e7c04fba1d0e542bdbf2ce6342c
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calcurse/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calcurse/package.nix b/pkgs/by-name/ca/calcurse/package.nix
index 944b7c5ef7f7..4ba26ec4ee70 100644
--- a/pkgs/by-name/ca/calcurse/package.nix
+++ b/pkgs/by-name/ca/calcurse/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pkg-config,
   stdenv,
   fetchurl,
   ncurses,
@@ -11,14 +12,15 @@
 
 stdenv.mkDerivation rec {
   pname = "calcurse";
-  version = "4.8.1";
+  version = "4.8.2";
 
   src = fetchurl {
     url = "https://calcurse.org/files/${pname}-${version}.tar.gz";
-    hash = "sha256-2GuzcBT9abjYPMuQSsl5xrjd9Z7j28gPWidFJeTVgwo=";
+    hash = "sha256-hJuoUsfze2dyNlywxCqUzeD+de+6kTY+lqDn73l7pWU=";
   };
 
   buildInputs = [
+    pkg-config
     ncurses
     gettext
     python3
