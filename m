From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ergo: 6.0.5 -> 6.0.6
Date: Mon, 21 Sep 2026 15:15:31 +0000
Message-ID: <565579.patch.0391d34417f8@nixpkgs.nixlore.dev>
In-Reply-To: <565579@nixpkgs.nixlore.dev>
References: <565579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565579/commits/0391d34417f88c87db761aac2d93cb64dc001cd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ergo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/er/ergo/package.nix b/pkgs/by-name/er/ergo/package.nix
index aa29ccc07cc1..0412c401dcf6 100644
--- a/pkgs/by-name/er/ergo/package.nix
+++ b/pkgs/by-name/er/ergo/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ergo";
-  version = "6.0.5";
+  version = "6.0.6";
 
   src = fetchurl {
     url = "https://github.com/ergoplatform/ergo/releases/download/v${finalAttrs.version}/ergo-${finalAttrs.version}.jar";
-    sha256 = "sha256-Kn4peMsJU47WeA2FrjqjnB7M4Q5eWm4Nw82KsIeFFYg=";
+    sha256 = "sha256-IbkCOTOxm5i3601Qy3i8tsgnoP5lcRoAzq8bg/jzoyM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
