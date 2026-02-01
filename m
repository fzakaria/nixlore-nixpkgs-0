From: "LunaFox" <awakenedredstone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] animeko: mark broken
Date: Sun, 01 Feb 2026 02:33:25 +0000
Message-ID: <485812.patch.03384968de10@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812/commits/03384968de1099319d57fb44fa5f146b0f8b3b6b
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark broken due to a breaking change in JetBrains JCEF
https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4211365591
---
 pkgs/by-name/an/animeko/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index 8b46b3b138da..c449e47c09da 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -282,5 +282,8 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [
       "x86_64-linux"
     ];
+    # Mark broken due to a breaking change in JetBrains JCEF
+    # https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4211365591
+    broken = true;
   };
 })
