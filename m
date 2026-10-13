From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ergo: 6.0.7 -> 6.0.8
Date: Tue, 13 Oct 2026 07:37:42 +0000
Message-ID: <573516.patch.9de73c478807@nixpkgs.nixlore.dev>
In-Reply-To: <573516@nixpkgs.nixlore.dev>
References: <573516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573516/commits/9de73c478807aa5bba9bed7ec5d57f2ae3b2f044
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ergo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/er/ergo/package.nix b/pkgs/by-name/er/ergo/package.nix
index 41550a5245a5..ecd34163ab81 100644
--- a/pkgs/by-name/er/ergo/package.nix
+++ b/pkgs/by-name/er/ergo/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ergo";
-  version = "6.0.7";
+  version = "6.0.8";
 
   src = fetchurl {
     url = "https://github.com/ergoplatform/ergo/releases/download/v${finalAttrs.version}/ergo-${finalAttrs.version}.jar";
-    sha256 = "sha256-hhb0BRM1zzt+4/MJmCG3snsZE7zYu1lX7X/ELd4m6fo=";
+    sha256 = "sha256-4SafPJscddKfHxve1yAQF5LbQRGHVwFhI94RNmg1M0Y=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
