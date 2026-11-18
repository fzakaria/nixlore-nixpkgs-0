From: "KramLololo" <markbgmc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geist-font: 1.7.0 -> 1.9.2
Date: Wed, 18 Nov 2026 16:01:00 +0000
Message-ID: <589974.patch.40990cdc83e6@nixpkgs.nixlore.dev>
In-Reply-To: <589974@nixpkgs.nixlore.dev>
References: <589974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589974/commits/40990cdc83e65c8d286396b21e79a5ce72cbe110
X-GitHub-Login: KramLololo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geist-font/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
index f357e609482f..e2619949c5da 100644
--- a/pkgs/by-name/ge/geist-font/package.nix
+++ b/pkgs/by-name/ge/geist-font/package.nix
@@ -7,12 +7,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "geist-font";
-  version = "1.7.0";
+  version = "1.9.2";
 
   srcs = [
     (fetchzip {
-      url = "https://github.com/vercel/geist-font/releases/download/${finalAttrs.version}/geist-font-${finalAttrs.version}.zip";
-      hash = "sha256-BeS7QkBkRjqozrqzOm2lbc/vTG25OCoCgQr96T8ica4=";
+      url = "https://github.com/vercel/geist-font/releases/download/v${finalAttrs.version}/geist-font-v${finalAttrs.version}.zip";
+      hash = "sha256-BRx+tfFs9lurWWRBeyxe2voO8hnzJUOrLweqb4o4cM8=";
     })
   ];
 
