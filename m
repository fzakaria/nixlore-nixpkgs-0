From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightning: 26.06.10 -> 26.12rc4
Date: Wed, 09 Dec 2026 07:18:54 +0000
Message-ID: <599716.patch.39bf93390736@nixpkgs.nixlore.dev>
In-Reply-To: <599716@nixpkgs.nixlore.dev>
References: <599716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599716/commits/39bf93390736e27b95be651a36618750177f8dd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightning/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 1ceab005f7b8..3672f5704197 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -29,11 +29,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clightning";
-  version = "26.06.10";
+  version = "26.12rc4";
 
   src = fetchurl {
     url = "https://github.com/ElementsProject/lightning/releases/download/v${finalAttrs.version}/clightning-v${finalAttrs.version}.zip";
-    hash = "sha256-SRRWHm0QjazKAYPX5rOxwiTFgFl93Ls5cpnvWw/MMjA=";
+    hash = "sha256-QQE1Vuv7ZPGUFJkAbjMspT2wvKy7Cen+sdp4WOJwhS8=";
   };
 
   # Release archives can contain future-dated files (v26.06.10 used
