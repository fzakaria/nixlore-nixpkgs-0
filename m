From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ticktick: 8.0.11 -> 8.0.30
Date: Wed, 11 Nov 2026 00:33:18 +0000
Message-ID: <586499.patch.cf91080bf70f@nixpkgs.nixlore.dev>
In-Reply-To: <586499@nixpkgs.nixlore.dev>
References: <586499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586499/commits/cf91080bf70f28bf10bac2cf4e4d0424098781f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ticktick/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
index 0479b3875e5f..efbf3a5087fc 100644
--- a/pkgs/by-name/ti/ticktick/package.nix
+++ b/pkgs/by-name/ti/ticktick/package.nix
@@ -19,18 +19,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ticktick";
-  version = "8.0.11";
+  version = "8.0.30";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "${baseUrl}/linux/linux_deb_x64/ticktick-${finalAttrs.version}-amd64.deb";
-        hash = "sha256-zXZF3n2lqdF8pTdR/giN8iQ3fubxnUYo4u5lwkJd2k4=";
+        hash = "sha256-Yt9cAF06xqcur1u/2CklGA8HnDSofNuc6uDh+Tlu+zY=";
       }
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       fetchurl {
         url = "${baseUrl}/linux/linux_deb_arm64/ticktick-${finalAttrs.version}-arm64.deb";
-        hash = "sha256-LEiomT1Xw/5KYuSGXBH1lgPzBAI1gRxC5C/jZysPqYM=";
+        hash = "sha256-a6yeSEonnPEjXA7b1c02feSsTokGVECSg+Y5NCJCef8=";
       }
     else
       throw "Unsupported system: ${stdenv.hostPlatform.system}";
