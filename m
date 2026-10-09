From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taze: 21.2.0 -> 21.3.0
Date: Fri, 09 Oct 2026 22:07:17 +0000
Message-ID: <572267.patch.fcd74cef9f97@nixpkgs.nixlore.dev>
In-Reply-To: <572267@nixpkgs.nixlore.dev>
References: <572267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572267/commits/fcd74cef9f973181771854cbe560ef053d95faa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taze/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taze/package.nix b/pkgs/by-name/ta/taze/package.nix
index ca249412e1e9..8b7325affbaa 100644
--- a/pkgs/by-name/ta/taze/package.nix
+++ b/pkgs/by-name/ta/taze/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "taze";
-  version = "21.2.0";
+  version = "21.3.0";
 
   src = fetchFromGitHub {
     owner = "antfu-collective";
     repo = "taze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-raAtOH9fVaN8BuQASXailJLMWKUKi0zhZ+/rECcgAQo=";
+    hash = "sha256-ZKA1b8r/THz+0+TZ31oT11gq9JryB7yM0KT6zu3umQQ=";
   };
 
   pnpmDeps = fetchPnpmDeps {
