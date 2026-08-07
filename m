From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasticscm-theme: 11.0.16.10303 -> 11.0.16.10350
Date: Fri, 07 Aug 2026 23:12:30 +0000
Message-ID: <550338.patch.81cbe60aeb8d@nixpkgs.nixlore.dev>
In-Reply-To: <550338@nixpkgs.nixlore.dev>
References: <550338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550338/commits/81cbe60aeb8da23a94a1fdf2fd8c55dbc3e4a1d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticscm-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticscm-theme/package.nix b/pkgs/by-name/pl/plasticscm-theme/package.nix
index 2063c76c6afc..22a888a412ab 100644
--- a/pkgs/by-name/pl/plasticscm-theme/package.nix
+++ b/pkgs/by-name/pl/plasticscm-theme/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "plasticscm-theme";
-  version = "11.0.16.10303";
+  version = "11.0.16.10350";
 
   src = fetchurl {
     url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-theme_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-prEL+oHC8mAYKXTuFWVkGP791O5XdNjvUDWfZP9Hzkg=";
+    hash = "sha256-ulPnu5athKMjYTBxVQhHfeh7tD++BY/sh/kd4AdXhTU=";
     nativeBuildInputs = [ dpkg ];
     downloadToTemp = true;
     recursiveHash = true;
