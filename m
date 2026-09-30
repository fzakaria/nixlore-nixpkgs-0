From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.1.8 -> 2.2.3
Date: Wed, 30 Sep 2026 09:46:53 +0000
Message-ID: <568553.patch.f07de15d4814@nixpkgs.nixlore.dev>
In-Reply-To: <568553@nixpkgs.nixlore.dev>
References: <568553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568553/commits/f07de15d4814dfa41ad67de0c6b46928c5ff9e29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index 9d09539b90aa..e75b2f203be3 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.1.8";
+  version = "2.2.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-PoHk9wxb66TJGIQ98QW48lpG1tOkzTJy/rXNr6qLirc=";
+      hash = "sha256-0tLr6H9asZtRvMD61x/A2Gp8konQFx72Qdk7FxNtXYw=";
     };
 
   patches = [
