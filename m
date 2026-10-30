From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] difftastic: 0.71.0 -> 0.72.0
Date: Fri, 30 Oct 2026 03:20:23 +0000
Message-ID: <580794.patch.de47081d106c@nixpkgs.nixlore.dev>
In-Reply-To: <580794@nixpkgs.nixlore.dev>
References: <580794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580794/commits/de47081d106cf0473cb66d714d3da5ea2adbc025
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wilfred/difftastic/compare/0.71.0...0.72.0
Changelog: https://github.com/Wilfred/difftastic/blob/refs/tags/0.72.0/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/di/difftastic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
index f8a28b303077..9c69e63c2abd 100644
--- a/pkgs/by-name/di/difftastic/package.nix
+++ b/pkgs/by-name/di/difftastic/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "difftastic";
-  version = "0.71.0";
+  version = "0.72.0";
 
   src = fetchFromGitHub {
     owner = "wilfred";
     repo = "difftastic";
     tag = finalAttrs.version;
-    hash = "sha256-xJdR/t6O8PavCKBiKnueiLR01g7nWGUHp9bcjOuDDA8=";
+    hash = "sha256-3soIU2TmHlUDVznmDm77iK+io8QZnhQ9/BkH71x89io=";
   };
 
-  cargoHash = "sha256-HEX8njuArbgMQI8yDr66siRB8t+4P2Q7rxHuCeaD9Uw=";
+  cargoHash = "sha256-KRgJ+9Sjm3elkXS+lkW6NeKyymp/3crpsuBNEQKnkvY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
