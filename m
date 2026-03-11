From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kilocode-cli: fix download
Date: Wed, 11 Mar 2026 08:10:55 +0000
Message-ID: <498767.patch.d89c922f5ca5@nixpkgs.nixlore.dev>
In-Reply-To: <498767@nixpkgs.nixlore.dev>
References: <498767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498767/commits/d89c922f5ca51bb90e7c72bd4f028da8fd1935f0
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kilocode-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kilocode-cli/package.nix b/pkgs/by-name/ki/kilocode-cli/package.nix
index 01531410a5ff..e86cbcf5bb0b 100644
--- a/pkgs/by-name/ki/kilocode-cli/package.nix
+++ b/pkgs/by-name/ki/kilocode-cli/package.nix
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "Kilo-Org";
-    repo = "kilocode";
+    repo = "kilocode-legacy";
     tag = "cli-v${finalAttrs.version}";
     hash = "sha256-XlJ9/9FABLpKVJXdIRzbzOpJVXdIzgFvPPeER1LRsuk=";
   };
