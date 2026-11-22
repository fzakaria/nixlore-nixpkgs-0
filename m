From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keystore-explorer: 5.7.0 -> 5.7.1
Date: Sun, 22 Nov 2026 20:07:53 +0000
Message-ID: <591829.patch.e8fac48f6e34@nixpkgs.nixlore.dev>
In-Reply-To: <591829@nixpkgs.nixlore.dev>
References: <591829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591829/commits/e8fac48f6e34821413bf9e1dc799db6afbdc9d18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keystore-explorer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keystore-explorer/package.nix b/pkgs/by-name/ke/keystore-explorer/package.nix
index dd72c71dd295..7588a2b35fed 100644
--- a/pkgs/by-name/ke/keystore-explorer/package.nix
+++ b/pkgs/by-name/ke/keystore-explorer/package.nix
@@ -11,13 +11,13 @@ let
   jdk = jdk17;
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.7.0";
+  version = "5.7.1";
   pname = "keystore-explorer";
   src = fetchzip {
     url = "https://github.com/kaikramer/keystore-explorer/releases/download/v${finalAttrs.version}/kse-${
       lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
     }.zip";
-    sha256 = "sha256-yYekrnutgy2KFmQDRAU2BUrj6XqmsE9i9AhnAB/U2ko=";
+    sha256 = "sha256-vEDVmZ6FXZaADGBeVdCMwP3gwAqAqnH8o3qiaKNur3o=";
   };
 
   # glib is necessary so file dialogs don't hang.
