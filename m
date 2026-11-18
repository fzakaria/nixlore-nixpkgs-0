From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.opentelemetry: 1.4.2 -> 1.5.0
Date: Wed, 18 Nov 2026 09:46:03 +0000
Message-ID: <589856.patch.dadfc6356530@nixpkgs.nixlore.dev>
In-Reply-To: <589856@nixpkgs.nixlore.dev>
References: <589856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589856/commits/dadfc6356530c30a229772cbda91978328612f5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/opentelemetry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/opentelemetry/default.nix b/pkgs/development/php-packages/opentelemetry/default.nix
index 033a02f5ad48..fca851c1514a 100644
--- a/pkgs/development/php-packages/opentelemetry/default.nix
+++ b/pkgs/development/php-packages/opentelemetry/default.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "1.4.2";
+  version = "1.5.0";
 in
 buildPecl rec {
   inherit version;
@@ -15,7 +15,7 @@ buildPecl rec {
     owner = "open-telemetry";
     repo = "opentelemetry-php-instrumentation";
     tag = version;
-    hash = "sha256-5ixWposR7ES2UN4fapCTizQgqHzcbdCHTgXjFAzlxyM=";
+    hash = "sha256-axQfDn9usqmvdOaRacsXZND1zOMpbOFxHSKPt9F4t3M=";
   };
 
   sourceRoot = "${src.name}/ext";
