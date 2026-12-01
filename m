From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-core-utils: 7.8.0 -> 7.9.0
Date: Tue, 01 Dec 2026 22:48:05 +0000
Message-ID: <596320.patch.3e65547b308c@nixpkgs.nixlore.dev>
In-Reply-To: <596320@nixpkgs.nixlore.dev>
References: <596320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596320/commits/3e65547b308c32ae3fbfc38788c345e8adcbcbf2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b52f6e2c649396633d862e28561d573d57e4038)
---
 pkgs/by-name/no/node-core-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
index 409bb4a90ff7..da896e90d495 100644
--- a/pkgs/by-name/no/node-core-utils/package.nix
+++ b/pkgs/by-name/no/node-core-utils/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "node-core-utils";
-  version = "7.8.0";
+  version = "7.9.0";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "node-core-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xQT1dj3EGIF+Q3tWKbrmcDD359Mt34TYpl944M87H8k=";
+    hash = "sha256-mBeDBZB3hT2i39b416uk0hIuoPu96RTFcB7LULN8XAI=";
   };
 
-  npmDepsHash = "sha256-QkqY6O+JMyM5y0BZGghZOwwLySFoduhlBNdPV07I/ao=";
+  npmDepsHash = "sha256-m96GW6BJPUw03oTDglx6VMXlGtsolCkZyEyCJBD7Alk=";
 
   dontNpmBuild = true;
   dontNpmPrune = true;
