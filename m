From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.navbar-card: 1.7.2 -> 1.8.0
Date: Fri, 30 Oct 2026 03:11:04 +0000
Message-ID: <580792.patch.fb0cc1eba2ec@nixpkgs.nixlore.dev>
In-Reply-To: <580792@nixpkgs.nixlore.dev>
References: <580792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580792/commits/fb0cc1eba2ec286d3df4d6974696cb88d7fe1eec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/navbar-card/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
index 3c130d63f37f..3cc52ae5db3c 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "navbar-card";
-  version = "1.7.2";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "joseluis9595";
     repo = "lovelace-navbar-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UR3jclUzvDkwWgn60gaaLgCuLDbfIIx/tXWqAigRyMs=";
+    hash = "sha256-v9qXY/oRZ5CZjUcPH31jznQQtS/A6RjkMCTv0eTH1uQ=";
   };
 
   node_modules = stdenv.mkDerivation {
