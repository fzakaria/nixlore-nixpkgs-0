From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/45] capitaine-cursors: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:36:44 +0000
Message-ID: <492165.patch.89a73cb7b355@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/89a73cb7b355d046a39e617ef1a347ae1a760b49
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capitaine-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/capitaine-cursors/package.nix b/pkgs/by-name/ca/capitaine-cursors/package.nix
index b2d7fb323971..699aec8c5f0f 100644
--- a/pkgs/by-name/ca/capitaine-cursors/package.nix
+++ b/pkgs/by-name/ca/capitaine-cursors/package.nix
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   # Complains about not being able to find the fontconfig config file otherwise
-  FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+  env.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
 
   buildInputs = [
     inkscape
