From: "Turiiya" <34311583+ttytm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onlyoffice-desktopeditors: 9.0.0 -> 9.0.4
Date: Tue, 25 Nov 2025 11:35:35 +0000
Message-ID: <464905.patch.ec04a29f41e1@nixpkgs.nixlore.dev>
In-Reply-To: <464905@nixpkgs.nixlore.dev>
References: <464905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464905/commits/ec04a29f41e11ac82d0ec2dab5292d3a44c02b9b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 02d7e2ef973e77f1fd020e499ca71eb6cd70faae)
---
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index a73630f1061d..f5eb3e43341a 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -66,11 +66,11 @@ let
 
   derivation = stdenv.mkDerivation rec {
     pname = "onlyoffice-desktopeditors";
-    version = "9.0.0";
+    version = "9.0.4";
     minor = null;
     src = fetchurl {
       url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_amd64.deb";
-      hash = "sha256-mGjFFuuplGINgjuIEHoO3AO4ppkum1lifj5ukbfWWS8=";
+      hash = "sha256-wO4t9lE7gHmu41/Q2lYHVZu/oFwaBLY2BndomaFdYho=";
     };
 
     nativeBuildInputs = [
