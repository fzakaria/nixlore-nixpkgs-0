From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fallout-ce: add iedame to maintainers
Date: Wed, 02 Dec 2026 06:20:16 +0000
Message-ID: <596445.patch.fa66507345fc@nixpkgs.nixlore.dev>
In-Reply-To: <596445@nixpkgs.nixlore.dev>
References: <596445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596445/commits/fa66507345fcd9660aba0305ee3887cbf5e5b950
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fa/fallout-ce/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
index b331047b974d..abed9a8dd219 100644
--- a/pkgs/by-name/fa/fallout-ce/package.nix
+++ b/pkgs/by-name/fa/fallout-ce/package.nix
@@ -121,7 +121,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/alexbatalov/fallout1-ce";
     license = lib.licenses.sustainableUse;
-    maintainers = with lib.maintainers; [ hughobrien ];
+    maintainers = with lib.maintainers; [
+      hughobrien
+      iedame
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "fallout-ce";
   };
