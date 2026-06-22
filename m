From: "Benjamin Bugl" <benjamin.bugl@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nrfconnect: 5.2.1 -> 5.3.1
Date: Mon, 22 Jun 2026 12:40:20 +0000
Message-ID: <534241.patch.b40172f3a466@nixpkgs.nixlore.dev>
In-Reply-To: <534241@nixpkgs.nixlore.dev>
References: <534241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534241/commits/b40172f3a466b1c6d2da5c8d5c1260480594a2de
X-GitHub-Login: benjaminbugl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrfconnect/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nr/nrfconnect/package.nix b/pkgs/by-name/nr/nrfconnect/package.nix
index ac2566d1928f..3cab06663ea4 100644
--- a/pkgs/by-name/nr/nrfconnect/package.nix
+++ b/pkgs/by-name/nr/nrfconnect/package.nix
@@ -8,11 +8,11 @@
 
 let
   pname = "nrfconnect";
-  version = "5.2.1";
+  version = "5.3.1";
 
   src = fetchurl {
     url = "https://eu.files.nordicsemi.com/ui/api/v1/download?repoKey=web-assets-com_nordicsemi&path=external%2fswtools%2fncd%2flauncher%2fv${version}%2fnrfconnect-${version}-x86_64.AppImage";
-    hash = "sha256-3YPH/HmeAHm1Cf4/tCUIRTdT3JX0tOLVS/b6lk27Wn4=";
+    hash = "sha256-IRpY8D9jigQjWvBVEfFshqTV4h9/6OaJf9T178B2m/c=";
     name = "${pname}-${version}.AppImage";
   };
 
