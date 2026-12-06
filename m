From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwproton-bin: dwproton-11.0-17 -> dwproton-11.0-18
Date: Sun, 06 Dec 2026 23:33:02 +0000
Message-ID: <598504.patch.3f4684a9f891@nixpkgs.nixlore.dev>
In-Reply-To: <598504@nixpkgs.nixlore.dev>
References: <598504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598504/commits/3f4684a9f8915d50015a18942f0a0dee54d0a6d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwproton-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
index ac7ccfc5b9ee..70d02f090117 100644
--- a/pkgs/by-name/dw/dwproton-bin/package.nix
+++ b/pkgs/by-name/dw/dwproton-bin/package.nix
@@ -8,14 +8,14 @@ mkProtonBinDerivation (finalAttrs: {
   steamDisplayName = "dwproton";
 
   pname = "dwproton-bin";
-  version = "dwproton-11.0-17";
+  version = "dwproton-11.0-18";
 
   variants = {
     "x86_64-linux" = {
       toolName = "${finalAttrs.version}-x86_64";
       src = fetchzip {
         url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
-        hash = "sha256-58pd22pNMz+lyp7xYn/nxE6Kere4gh3OiHUwuGsoXfk=";
+        hash = "sha256-F0bNb4rRJmJv3xTrau7/u5zJhzJ2OTotkyBkprQSfng=";
       };
     };
   };
