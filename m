From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.30.9 -> 1.30.15
Date: Fri, 11 Dec 2026 09:36:09 +0000
Message-ID: <600705.patch.a3ab177c2230@nixpkgs.nixlore.dev>
In-Reply-To: <600705@nixpkgs.nixlore.dev>
References: <600705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600705/commits/a3ab177c223021158d960dc4a0b97f047028b22f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211093609.RhRYtHe6TCnBllnD6Ba0fmAdCK9o-poPv3DUVKimHDE@z>

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index 0716a073b287..637936e782d8 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "remnote";
-  version = "1.30.9";
+  version = "1.30.15";
 
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${finalAttrs.version}.AppImage";
-    hash = "sha256-a3M2V9PZUEJcc5lmjeb1omtOHUb0fnD8l39rfQbXxE4=";
+    hash = "sha256-1GicmsFG3Wc+4fV5cuaqE2aoDfYFYrngcvo5BOwMsqc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
