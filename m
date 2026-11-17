From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mrrescue: switch from sha256 to hash
Date: Tue, 17 Nov 2026 21:25:14 +0000
Message-ID: <589642.patch.dede938ddd26@nixpkgs.nixlore.dev>
In-Reply-To: <589642@nixpkgs.nixlore.dev>
References: <589642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589642/commits/dede938ddd26122d8dbbd27b942b21164be5a88f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrrescue/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mr/mrrescue/package.nix b/pkgs/by-name/mr/mrrescue/package.nix
index e8c487c8b908..585f20cf7c3d 100644
--- a/pkgs/by-name/mr/mrrescue/package.nix
+++ b/pkgs/by-name/mr/mrrescue/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     exec = "mrrescue";
     icon = fetchurl {
       url = "http://tangramgames.dk/img/thumb/mrrescue.png";
-      sha256 = "1y5ahf0m01i1ch03axhvp2kqc6lc1yvh59zgvgxw4w7y3jryw20k";
+      hash = "sha256-Ewjusxz+cML72++nArcPjBqGp7gbdjUAZCEGUIGDqvg=";
     };
     comment = "Arcade-style fire fighting game";
     desktopName = "Mr. Rescue";
