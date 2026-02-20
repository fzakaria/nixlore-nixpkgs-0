From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bazarr: add diogotcorreia as maintainer
Date: Fri, 20 Feb 2026 11:46:34 +0000
Message-ID: <492440.patch.4859e845a4cf@nixpkgs.nixlore.dev>
In-Reply-To: <492440@nixpkgs.nixlore.dev>
References: <492440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492440/commits/4859e845a4cf1028c7dcb51ea6d8c1f79631a1a2
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25a19483f67154d2cc2a9aaaadf555b628099020)
---
 pkgs/by-name/ba/bazarr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index 7b3cc217de58..571b3c2df89f 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.bazarr.media/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ diogotcorreia ];
     mainProgram = "bazarr";
     platforms = lib.platforms.all;
   };
