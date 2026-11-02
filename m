From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plus42: 1.4 -> 1.5.1
Date: Mon, 02 Nov 2026 23:35:56 +0000
Message-ID: <582468.patch.2a319827e958@nixpkgs.nixlore.dev>
In-Reply-To: <582468@nixpkgs.nixlore.dev>
References: <582468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582468/commits/2a319827e958854dd9599d346aa6ed2ae4703b38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plus42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plus42/package.nix b/pkgs/by-name/pl/plus42/package.nix
index 0e47ff18dc00..b16ccca0ec11 100644
--- a/pkgs/by-name/pl/plus42/package.nix
+++ b/pkgs/by-name/pl/plus42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plus42";
-  version = "1.4";
+  version = "1.5.1";
 
   src = fetchurl {
     url = "https://thomasokken.com/plus42/upstream/plus42-upstream-${finalAttrs.version}.tgz";
-    hash = "sha256-U45Gf8boqbJ+MMUbKaaosFBhETAxZR6bQCyvKuAri60=";
+    hash = "sha256-hCM+nZw5yyZ1tIQ5JB5kTyjGChm9mxyYfhKlxfpQkbw=";
   };
 
   nativeBuildInputs = [
