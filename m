From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium-hsts-preload-list: 159.0.8145.1 -> 161.0.8209.2
Date: Wed, 09 Dec 2026 03:00:27 +0000
Message-ID: <599677.patch.570ed324a3df@nixpkgs.nixlore.dev>
In-Reply-To: <599677@nixpkgs.nixlore.dev>
References: <599677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599677/commits/570ed324a3df34cea268c80b590d5798c0104309
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromium-hsts-preload-list/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
index c9a341615bdc..17ee4b85f62c 100644
--- a/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
+++ b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "chromium-hsts-preload-list";
-  version = "159.0.8145.1";
+  version = "161.0.8209.2";
 
   src = fetchurl {
     url = "https://raw.github.com/chromium/chromium/${finalAttrs.version}/net/http/transport_security_state_static.json";
-    hash = "sha256-zXE0AIP2qIbW42TeSBp6uYlKZyTUPsvzSpziXUtOcqU=";
+    hash = "sha256-+v7QxsV4zVFXWpgIE32xJotExVsxtB3Vof8dW45HUBg=";
   };
 
   dontUnpack = true;
