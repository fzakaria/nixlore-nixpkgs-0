From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xprop: add nick-linux to maintainers
Date: Wed, 10 Jun 2026 02:07:58 +0000
Message-ID: <530179.patch.6de3aa5f591e@nixpkgs.nixlore.dev>
In-Reply-To: <530179@nixpkgs.nixlore.dev>
References: <530179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530179/commits/6de3aa5f591e3906f1b924f8668ca027f94a7fb7
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xprop/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xp/xprop/package.nix b/pkgs/by-name/xp/xprop/package.nix
index 9943a313949d..53524a8d2763 100644
--- a/pkgs/by-name/xp/xprop/package.nix
+++ b/pkgs/by-name/xp/xprop/package.nix
@@ -45,7 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
       mit
     ];
     mainProgram = "xprop";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
     platforms = lib.platforms.unix;
   };
 })
