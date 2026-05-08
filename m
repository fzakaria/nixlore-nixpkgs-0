From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/39] appgate-sdp: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:56 +0000
Message-ID: <518115.patch.fe84ebb92fe1@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/fe84ebb92fe1335b4f9635690885201223273e89
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appgate-sdp/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index baf8eca6ddf2..86312c4add06 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -33,6 +33,7 @@
   openssl,
   pango,
   python3,
+  python3Packages,
   stdenv,
   systemd,
   xdg-utils,
@@ -113,7 +114,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     python3
-    python3.pkgs.dbus-python
+    python3Packages.dbus-python
   ];
 
   nativeBuildInputs = [
