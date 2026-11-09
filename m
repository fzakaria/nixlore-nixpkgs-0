From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hoppscotch: 26.9.0-0 -> 26.11.1-0
Date: Mon, 09 Nov 2026 17:21:33 +0000
Message-ID: <585593.patch.36061be4dbfb@nixpkgs.nixlore.dev>
In-Reply-To: <585593@nixpkgs.nixlore.dev>
References: <585593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585593/commits/36061be4dbfbf8c4b09442d5835ce448521badfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hoppscotch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/hoppscotch/package.nix b/pkgs/by-name/ho/hoppscotch/package.nix
index 801aa9b59b67..5cb37632b485 100644
--- a/pkgs/by-name/ho/hoppscotch/package.nix
+++ b/pkgs/by-name/ho/hoppscotch/package.nix
@@ -8,18 +8,18 @@
 
 let
   pname = "hoppscotch";
-  version = "26.9.0-0";
+  version = "26.11.1-0";
 
   src =
     fetchurl
       {
         aarch64-darwin = {
           url = "https://github.com/hoppscotch/releases/releases/download/v${version}/Hoppscotch_mac_aarch64.dmg";
-          hash = "sha256-pK6+YBhkZLwldAF34SYMLjMjr4Ol9b7WIyWuI+9lOhs=";
+          hash = "sha256-UnQgMSJzaFt8C5sKvrFK2mlc8bKM7tOrhfKM/IxsasY=";
         };
         x86_64-linux = {
           url = "https://github.com/hoppscotch/releases/releases/download/v${version}/Hoppscotch_linux_x64.AppImage";
-          hash = "sha256-QXY9fPTc7lg0X+x46todzcWDaDpT91gJ8n+xztJnjm8=";
+          hash = "sha256-pHQZ+KpziObVaZjEmOwle+aZ7yOf+tFTkFClvhWxVgk=";
         };
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
