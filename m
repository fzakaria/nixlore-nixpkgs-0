From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] difftastic: 0.67.0 -> 0.68.0
Date: Tue, 17 Mar 2026 04:34:09 +0000
Message-ID: <500629.patch.4186d70ed6c9@nixpkgs.nixlore.dev>
In-Reply-To: <500629@nixpkgs.nixlore.dev>
References: <500629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500629/commits/4186d70ed6c92c0c399817914be45096d3fd80ee
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wilfred/difftastic/compare/0.67.0...0.68.0
Changelog: https://github.com/Wilfred/difftastic/blob/refs/tags/0.68.0/CHANGELOG.md
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/di/difftastic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
index 92895f658894..b53c44e0784c 100644
--- a/pkgs/by-name/di/difftastic/package.nix
+++ b/pkgs/by-name/di/difftastic/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "difftastic";
-  version = "0.67.0";
+  version = "0.68.0";
 
   src = fetchFromGitHub {
     owner = "wilfred";
     repo = "difftastic";
     tag = finalAttrs.version;
-    hash = "sha256-AgY/v1z4ETHawT+yEwTEaPOLC9GmhR8bGUUBKHY/meQ=";
+    hash = "sha256-4CkAifz48qLegXTBmXqJe3+LAE1uCUUb28ZgXTVggOk=";
   };
 
-  cargoHash = "sha256-TTg5Cky1exlvJokIw1IFGbPq4eJe2xSAPsGgI7BU+Jw=";
+  cargoHash = "sha256-MwoRr8aQAT5plkfapAY2oPrSYYmHGeqxOhCpOMEtUoc=";
 
   buildInputs = [ rust-jemalloc-sys ];
 
