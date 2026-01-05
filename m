From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plasticscm-theme: 11.0.16.9791 -> 11.0.16.9843
Date: Mon, 05 Jan 2026 01:51:25 +0000
Message-ID: <477013.patch.05274d986f29@nixpkgs.nixlore.dev>
In-Reply-To: <477013@nixpkgs.nixlore.dev>
References: <477013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477013/commits/05274d986f29c50442156cb2bdf2ce71d7fa11ea
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticscm-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticscm-theme/package.nix b/pkgs/by-name/pl/plasticscm-theme/package.nix
index 98b50427ffce..63b3b7c624bd 100644
--- a/pkgs/by-name/pl/plasticscm-theme/package.nix
+++ b/pkgs/by-name/pl/plasticscm-theme/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "plasticscm-theme";
-  version = "11.0.16.9791";
+  version = "11.0.16.9843";
 
   src = fetchurl {
     url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-theme_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-sInKMW6KoUNZ/06+E8MTGyVtOd+8wFLPrFibNw/DYQ0=";
+    hash = "sha256-GpfgAOX9siNQfNKRxEyKdfOmQbT1+aeZ+oKQMN+l+k4=";
   };
 
   nativeBuildInputs = [
