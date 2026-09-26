From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] ladspaPlugins: fix homepage
Date: Sat, 26 Sep 2026 10:22:24 +0000
Message-ID: <567134.patch.0ae3ef4d82c7@nixpkgs.nixlore.dev>
In-Reply-To: <567134@nixpkgs.nixlore.dev>
References: <567134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567134/commits/0ae3ef4d82c78fc087b71ef44bffa3fb7e5820fb
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladspaPlugins/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/ladspaPlugins/package.nix b/pkgs/by-name/la/ladspaPlugins/package.nix
index 4f61faacdab6..4a0ad4efabde 100644
--- a/pkgs/by-name/la/ladspaPlugins/package.nix
+++ b/pkgs/by-name/la/ladspaPlugins/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "http://plugin.org.uk/";
+    homepage = "https://github.com/swh/ladspa";
     description = "LADSPA format audio plugins";
     license = lib.licenses.gpl2Only;
     maintainers = [ lib.maintainers.magnetophon ];
