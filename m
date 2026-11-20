From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.opentelemetry: 1.4.2 -> 1.5.0
Date: Fri, 20 Nov 2026 11:18:13 +0000
Message-ID: <590818.patch.763d3e75de5c@nixpkgs.nixlore.dev>
In-Reply-To: <590818@nixpkgs.nixlore.dev>
References: <590818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590818/commits/763d3e75de5c63a25eeec6ee7fcbabda0539662f
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/opentelemetry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/opentelemetry/default.nix b/pkgs/development/php-packages/opentelemetry/default.nix
index db6f878d7004..6fe697169ac7 100644
--- a/pkgs/development/php-packages/opentelemetry/default.nix
+++ b/pkgs/development/php-packages/opentelemetry/default.nix
@@ -6,13 +6,13 @@
 
 buildPecl (finalAttrs: {
   pname = "opentelemetry";
-  version = "1.4.2";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-php-instrumentation";
     tag = finalAttrs.version;
-    hash = "sha256-5ixWposR7ES2UN4fapCTizQgqHzcbdCHTgXjFAzlxyM=";
+    hash = "sha256-axQfDn9usqmvdOaRacsXZND1zOMpbOFxHSKPt9F4t3M=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/ext";
