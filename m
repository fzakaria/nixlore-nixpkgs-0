From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] chromium-hsts-preload-list: 153.0.7990.1 -> 155.0.8053.3
Date: Sat, 31 Oct 2026 14:36:41 +0000
Message-ID: <581424.patch.86809d1fe57c@nixpkgs.nixlore.dev>
In-Reply-To: <581424@nixpkgs.nixlore.dev>
References: <581424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581424/commits/86809d1fe57c6681dbe2cd09122dcdb2beef51ec
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 552d4b254316b9aa0ac605a91b389f310ed132dd)
---
 pkgs/by-name/ch/chromium-hsts-preload-list/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
index 63b27cb17fee..86672afb90e3 100644
--- a/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
+++ b/pkgs/by-name/ch/chromium-hsts-preload-list/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "chromium-hsts-preload-list";
-  version = "153.0.7990.1";
+  version = "155.0.8053.3";
 
   src = fetchurl {
     url = "https://raw.github.com/chromium/chromium/${finalAttrs.version}/net/http/transport_security_state_static.json";
-    hash = "sha256-ObT9lWtjw/V0UGY552pEWJ6KbfF0izB/zJ7v+00IFB8=";
+    hash = "sha256-GIC2O/GOHi7MpYKiLYlmiLHwh1nzvdCHcUSb3fC18I4=";
   };
 
   dontUnpack = true;
