From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todesk: 4.7.2.0 -> 4.8.6.2
Date: Fri, 22 May 2026 22:12:07 +0000
Message-ID: <523167.patch.6b4ce592e182@nixpkgs.nixlore.dev>
In-Reply-To: <523167@nixpkgs.nixlore.dev>
References: <523167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523167/commits/6b4ce592e182a49c3bd5d64d7c863cc07e354027
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todesk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index af90b505eaae..9b64c5da36db 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -36,13 +36,13 @@
 }:
 
 let
-  version = "4.7.2.0";
+  version = "4.8.6.2";
   todesk-unwrapped = stdenv.mkDerivation (finalAttrs: {
     pname = "todesk-unwrapped";
     version = version;
     src = fetchurl {
-      url = "https://web.archive.org/web/20250302114501if_/https://newdl.todesk.com/linux/todesk-v4.7.2.0-amd64.deb";
-      hash = "sha256-v7VpXXFVaKI99RpzUWfAc6eE7NHGJeFrNeUTbVuX+yg=";
+      url = "https://web.archive.org/web/20260329112316if_/https://dl.todesk.com/linux/todesk-v4.8.6.2-amd64.deb";
+      hash = "sha256-s/Kvf8EglIkD3zqkVZVctYI/tcH17H3KF6yKTLpTyAg=";
     };
     nativeBuildInputs = [ dpkg ];
 
