From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] channel main program
Date: Wed, 17 Jun 2026 00:46:42 +0000
Message-ID: <532513.patch.5457531f1fe2@nixpkgs.nixlore.dev>
In-Reply-To: <532513@nixpkgs.nixlore.dev>
References: <532513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532513/commits/5457531f1fe266738787dee09e463aafac34273f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
index 33c17020a70e..4d70d0da0d04 100644
--- a/pkgs/by-name/ri/river-channel/package.nix
+++ b/pkgs/by-name/ri/river-channel/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://codeberg.org/Sivecano/channel/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ ];
-    mainProgram = "river-channel";
+    mainProgram = "channel";
     inherit (zig.meta) platforms;
   };
 })
