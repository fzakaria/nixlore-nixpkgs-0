From: "Turiiya" <34311583+ttytm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onlyoffice-desktopeditors: 9.0.4 -> 9.1.0
Date: Tue, 25 Nov 2025 11:35:36 +0000
Message-ID: <464905.patch.b368ff8d110f@nixpkgs.nixlore.dev>
In-Reply-To: <464905@nixpkgs.nixlore.dev>
References: <464905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464905/commits/b368ff8d110f5042d91a80e7ba01262a48651da9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff10a3b1bd3971a1ba34d7f8506d7f5fe172aba5)
---
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index f5eb3e43341a..560763fb7024 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -22,6 +22,7 @@
   gst_all_1,
   gtk2,
   gtk3,
+  libnotify,
   libpulseaudio,
   libudev0-shim,
   libdrm,
@@ -66,11 +67,11 @@ let
 
   derivation = stdenv.mkDerivation rec {
     pname = "onlyoffice-desktopeditors";
-    version = "9.0.4";
+    version = "9.1.0";
     minor = null;
     src = fetchurl {
       url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_amd64.deb";
-      hash = "sha256-wO4t9lE7gHmu41/Q2lYHVZu/oFwaBLY2BndomaFdYho=";
+      hash = "sha256-D36E7hYCTJ9Lw9XnB8nxMGMJDJRhM+K+bviuM9uuzhk=";
     };
 
     nativeBuildInputs = [
@@ -95,6 +96,7 @@ let
       gst_all_1.gstreamer
       gtk2
       gtk3
+      libnotify
       libpulseaudio
       libdrm
       nspr
