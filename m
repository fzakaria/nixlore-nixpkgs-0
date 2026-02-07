From: "Peter-Winlett" <peter@winlett.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terraria-server: update version to 1.4.5.4
Date: Sat, 07 Feb 2026 00:41:35 +0000
Message-ID: <487806.patch.c8fe44f16d16@nixpkgs.nixlore.dev>
In-Reply-To: <487806@nixpkgs.nixlore.dev>
References: <487806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487806/commits/c8fe44f16d166edc38667db30265e084c9d5c254
X-GitHub-Login: Peter-Lande
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraria-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terraria-server/package.nix b/pkgs/by-name/te/terraria-server/package.nix
index 2e3ada02c8aa..66f455e085fe 100644
--- a/pkgs/by-name/te/terraria-server/package.nix
+++ b/pkgs/by-name/te/terraria-server/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "terraria-server";
-  version = "1.4.5.3";
+  version = "1.4.5.4";
   urlVersion = lib.replaceStrings [ "." ] [ "" ] finalAttrs.version;
 
   src = fetchurl {
     url = "https://terraria.org/api/download/pc-dedicated-server/terraria-server-${finalAttrs.urlVersion}.zip";
-    hash = "sha256-5W6XpGaWQTs9lSy1UJq60YR6mfvb3LTts9ppK05XNCg=";
+    hash = "sha256-0yxPGpF86onS49M51tmFEvrs79BWykr3Z8VznVsfsI8=";
   };
 
   nativeBuildInputs = [
