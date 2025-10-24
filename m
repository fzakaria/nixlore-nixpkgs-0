From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpra-html5: 17.1 -> 22.1
Date: Fri, 24 Oct 2025 11:45:04 +0000
Message-ID: <455214.patch.4b9d0ed676b1@nixpkgs.nixlore.dev>
In-Reply-To: <455214@nixpkgs.nixlore.dev>
References: <455214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455214/commits/4b9d0ed676b13fba6647f2b471c08092443b89fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpra-html5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
index 3fda3d96c67f..804bff23da91 100644
--- a/pkgs/by-name/xp/xpra-html5/package.nix
+++ b/pkgs/by-name/xp/xpra-html5/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xpra-html5";
-  version = "17.1";
+  version = "22.1";
 
   src = fetchFromGitHub {
     owner = "Xpra-org";
     repo = "xpra-html5";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vmv3L5Fcq1GF/txqHV6pCT530SFKm0RpfGmI4BLGGp0=";
+    hash = "sha256-EMeP+3dUY/I6ZoyvpymuSiUUk3woLFznv0QJQ5y/obg=";
   };
 
   buildInputs = [
