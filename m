From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] collada-dom: unbreak on darwin
Date: Tue, 01 Dec 2026 19:14:36 +0000
Message-ID: <596225.patch.2a09e913bd22@nixpkgs.nixlore.dev>
In-Reply-To: <596225@nixpkgs.nixlore.dev>
References: <596225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596225/commits/2a09e913bd2239e301d71a33c26f3093ead1b72d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/co/collada-dom/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
index cbe0004d46b0..9a8afc29b1ed 100644
--- a/pkgs/by-name/co/collada-dom/package.nix
+++ b/pkgs/by-name/co/collada-dom/package.nix
@@ -64,8 +64,5 @@ stdenv.mkDerivation (finalAttrs: {
       nim65s
     ];
     platforms = lib.platforms.all;
-
-    # Fails to build.
-    badPlatforms = lib.platforms.darwin;
   };
 })
