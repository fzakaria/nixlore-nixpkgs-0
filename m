From: "bolives-hax" <git@bl0v3.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rtorrent: 0.15.5 -> 0.15.6
Date: Fri, 07 Nov 2025 22:52:51 +0000
Message-ID: <459605.patch.42a4a4395d7a@nixpkgs.nixlore.dev>
In-Reply-To: <459605@nixpkgs.nixlore.dev>
References: <459605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459605/commits/42a4a4395d7a9373fb687b3e73ec692801ab2a96
X-GitHub-Login: lethargynavigator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6a4392454637e45ba3087c9e4a12c8e9b62fcca)
---
 pkgs/by-name/rt/rtorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 8cd504e6b4a1..c4e8959394e2 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rakshasa-rtorrent";
-  version = "0.15.5";
+  version = "0.15.6";
 
   src = fetchFromGitHub {
     owner = "rakshasa";
     repo = "rtorrent";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZUZR/ydGhxLbjMEDAlbU5IbAxU1dCd0vvATdsn0NMQc=";
+    hash = "sha256-B/5m1JXdUpczUMNN4cy5p6YurjmRFxMQHG3cQFSmZSs=";
   };
 
   outputs = [
