From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] appstream: adopt by eclairevoyant
Date: Fri, 27 Nov 2026 15:11:17 +0000
Message-ID: <594220.patch.6826ffa8c85c@nixpkgs.nixlore.dev>
In-Reply-To: <594220@nixpkgs.nixlore.dev>
References: <594220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594220/commits/6826ffa8c85cdf67e60c1e107e21b25e60353b04
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd54956b06650f72989428c3516bc10eb0fa8df7)
---
 pkgs/development/libraries/appstream/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index 9cc3d3f2b040..bfbf72f91457 100644
--- a/pkgs/development/libraries/appstream/default.nix
+++ b/pkgs/development/libraries/appstream/default.nix
@@ -145,5 +145,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "appstreamcli";
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "appstream" ];
+    maintainers = with lib.maintainers; [ eclairevoyant ];
   };
 })
