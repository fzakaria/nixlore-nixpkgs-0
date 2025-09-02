From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightning: 25.05 -> 25.09
Date: Tue, 02 Sep 2025 07:45:11 +0000
Message-ID: <439448.patch.8b7938289141@nixpkgs.nixlore.dev>
In-Reply-To: <439448@nixpkgs.nixlore.dev>
References: <439448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439448/commits/8b7938289141f94dcf6860d65eef407a678de352
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightning/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 27f07acd62bd..d429f80679aa 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -29,11 +29,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "clightning";
-  version = "25.05";
+  version = "25.09";
 
   src = fetchurl {
     url = "https://github.com/ElementsProject/lightning/releases/download/v${version}/clightning-v${version}.zip";
-    hash = "sha256-ANYzpjVw9kGdsNvXW1A7sEug9utGmJTab87SqJSdgAc=";
+    hash = "sha256-KpX1jNq1buE9pUXn5Ih2EjnIyzx+yHjd1E7OhefNqy0=";
   };
 
   # when building on darwin we need cctools to provide the correct libtool
