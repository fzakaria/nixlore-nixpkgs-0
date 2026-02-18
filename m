From: "Marvin Drescher" <mdr@ssv-embedded.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nrfconnect: update to 5.2.1
Date: Wed, 18 Feb 2026 08:42:16 +0000
Message-ID: <491674.patch.a37d61724ee3@nixpkgs.nixlore.dev>
In-Reply-To: <491674@nixpkgs.nixlore.dev>
References: <491674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491674/commits/a37d61724ee34dd51c364c43fff42143a50eabd9
X-GitHub-Login: mdrssv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrfconnect/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nr/nrfconnect/package.nix b/pkgs/by-name/nr/nrfconnect/package.nix
index ac0573c38773..ac2566d1928f 100644
--- a/pkgs/by-name/nr/nrfconnect/package.nix
+++ b/pkgs/by-name/nr/nrfconnect/package.nix
@@ -8,11 +8,11 @@
 
 let
   pname = "nrfconnect";
-  version = "5.1.0";
+  version = "5.2.1";
 
   src = fetchurl {
-    url = "https://nsscprodmedia.blob.core.windows.net/prod/software-and-other-downloads/desktop-software/nrf-connect-for-desktop/${lib.versions.major version}-${lib.versions.minor version}-${lib.versions.patch version}/nrfconnect-${version}-x86_64.appimage";
-    hash = "sha256-QEoKIdi8tlZ86langbCYJXSO+dGONBEQPdwmREIhZBA=";
+    url = "https://eu.files.nordicsemi.com/ui/api/v1/download?repoKey=web-assets-com_nordicsemi&path=external%2fswtools%2fncd%2flauncher%2fv${version}%2fnrfconnect-${version}-x86_64.AppImage";
+    hash = "sha256-3YPH/HmeAHm1Cf4/tCUIRTdT3JX0tOLVS/b6lk27Wn4=";
     name = "${pname}-${version}.AppImage";
   };
 
