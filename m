From: "svenpol08" <svenpol8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shadps4: maintainer svenpol08 added
Date: Sat, 18 Apr 2026 19:26:58 +0000
Message-ID: <511214.patch.310e98b79612@nixpkgs.nixlore.dev>
In-Reply-To: <511214@nixpkgs.nixlore.dev>
References: <511214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511214/commits/310e98b796120c881b277d53139a1bc28ba8d2a2
X-GitHub-Login: svenpol08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index b7a248f85e4e..a94ad0a7b0cb 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -178,6 +178,7 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ryand56
       liberodark
+      noow33
     ];
     mainProgram = "shadps4";
     platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86_64;
