From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worktrunk: 0.82.0 -> 0.83.0
Date: Sun, 22 Nov 2026 07:25:12 +0000
Message-ID: <591619.patch.76086456f093@nixpkgs.nixlore.dev>
In-Reply-To: <591619@nixpkgs.nixlore.dev>
References: <591619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591619/commits/76086456f09384287fc31fe5005e0492ec9e9b40
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/max-sixty/worktrunk/compare/v0.82.0...v0.83.0
Changelog: https://github.com/max-sixty/worktrunk/blob/v0.83.0/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/wo/worktrunk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index 11e2a787d31f..bdec1e971ae8 100644
--- a/pkgs/by-name/wo/worktrunk/package.nix
+++ b/pkgs/by-name/wo/worktrunk/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worktrunk";
-  version = "0.82.0";
+  version = "0.83.0";
 
   src = fetchFromGitHub {
     owner = "max-sixty";
     repo = "worktrunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zrgjcw9n3UIbw5hMl/2XSwD3YdOhE7sY1OqlJstS/mk=";
+    hash = "sha256-yAdnbLzbNtWvDbEK4vKSutKxO8fGXlShjaHleFtkzTg=";
   };
 
-  cargoHash = "sha256-1jCoKyc9THLGpS5vDD4c/ZbopAIfMjXodW5PQlBSrqM=";
+  cargoHash = "sha256-hPFVoWhWv04mxOhKHbMSwNYDqaKmVcZFB0GujcbVk/c=";
 
   cargoBuildFlags = [ "--package=worktrunk" ];
 
