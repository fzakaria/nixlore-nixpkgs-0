From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appstream: adopt by eclairevoyant
Date: Sat, 21 Nov 2026 00:04:04 +0000
Message-ID: <591085.patch.cd54956b0665@nixpkgs.nixlore.dev>
In-Reply-To: <591085@nixpkgs.nixlore.dev>
References: <591085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591085/commits/cd54956b06650f72989428c3516bc10eb0fa8df7
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/appstream/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index cda9eb160161..a4780920cae2 100644
--- a/pkgs/development/libraries/appstream/default.nix
+++ b/pkgs/development/libraries/appstream/default.nix
@@ -145,5 +145,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "appstreamcli";
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "appstream" ];
+    maintainers = with lib.maintainers; [ eclairevoyant ];
   };
 })
