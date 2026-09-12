From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spellchecker-cli: 7.0.3 -> 7.0.4
Date: Sat, 12 Sep 2026 20:47:19 +0000
Message-ID: <562687.patch.958d2c66a165@nixpkgs.nixlore.dev>
In-Reply-To: <562687@nixpkgs.nixlore.dev>
References: <562687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562687/commits/958d2c66a165ccf580cd24d14ec5d4e5e7a064f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spellchecker-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spellchecker-cli/package.nix b/pkgs/by-name/sp/spellchecker-cli/package.nix
index d0ca76d7b009..2b86db509434 100644
--- a/pkgs/by-name/sp/spellchecker-cli/package.nix
+++ b/pkgs/by-name/sp/spellchecker-cli/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "spellchecker-cli";
-  version = "7.0.3";
+  version = "7.0.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -20,12 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tbroadley";
     repo = "spellchecker-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4rKUxXsZKsRDhMV0HL39yQyVNI0negCg97KsI+77oI4=";
+    hash = "sha256-+5hg7f8gV5CmRqD7RC/qnRNPkCOsAh65IE5QyQNUv7s=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-GWIjk8eV2yYwsAfe7IY2mjO/dk9mb4vXEOvp68y4eMk=";
+    hash = "sha256-lv72SIcf/xcNEEyLP1wgjiL/6Xi2GPMWT74B+MrK1m8=";
   };
 
   nativeBuildInputs = [
