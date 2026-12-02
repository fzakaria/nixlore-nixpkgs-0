From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.toothbrush-card: 0.39.0 -> 0.40.0
Date: Wed, 02 Dec 2026 22:16:45 +0000
Message-ID: <596830.patch.15cb7c24f57d@nixpkgs.nixlore.dev>
In-Reply-To: <596830@nixpkgs.nixlore.dev>
References: <596830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596830/commits/15cb7c24f57dd44146e4b6341d77521a9dc6c263
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/toothbrush-card/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
index e5c7f90c9c4a..e0df9c188b8c 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "toothbrush-card";
-  version = "0.39.0";
+  version = "0.40.0";
 
   src = fetchFromGitHub {
     owner = "mtheli";
     repo = "toothbrush-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w2+s41KRQQtHYmoePyX1sILlLYioPv5AT+ivVWg7hl0=";
+    hash = "sha256-RdjsYJfsxEe1G4kKHTZE1kIgxAou2sLD04De1oNZnWo=";
   };
 
-  npmDepsHash = "sha256-png+Asj6YEXeES400j+LMhfwP0s2FK3AmaOL95czXew=";
+  npmDepsHash = "sha256-5lw8EmIcUj1V2esTcNL3545eu2uWIup5SwEJOHCRp0Q=";
 
   postPatch = ''
     # do not embed build time
