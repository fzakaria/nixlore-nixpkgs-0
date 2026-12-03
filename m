From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maelstrom: add iedame to maintainers
Date: Thu, 03 Dec 2026 20:05:56 +0000
Message-ID: <597188.patch.5abc24479553@nixpkgs.nixlore.dev>
In-Reply-To: <597188@nixpkgs.nixlore.dev>
References: <597188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597188/commits/5abc244795531e36f785dd0f35f9a597f2c1fa72
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ma/maelstrom/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maelstrom/package.nix b/pkgs/by-name/ma/maelstrom/package.nix
index 74c25bcb6e18..ae3b209a14eb 100644
--- a/pkgs/by-name/ma/maelstrom/package.nix
+++ b/pkgs/by-name/ma/maelstrom/package.nix
@@ -128,7 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
       zlib
       cc-by-30 # artwork
     ];
-    maintainers = with lib.maintainers; [ tmountain ];
+    maintainers = with lib.maintainers; [
+      iedame
+      tmountain
+    ];
     mainProgram = "maelstrom";
     platforms = lib.platforms.unix;
   };
