From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazarr: add diogotcorreia as maintainer
Date: Fri, 20 Feb 2026 10:59:47 +0000
Message-ID: <492431.patch.25a19483f671@nixpkgs.nixlore.dev>
In-Reply-To: <492431@nixpkgs.nixlore.dev>
References: <492431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492431/commits/25a19483f67154d2cc2a9aaaadf555b628099020
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazarr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
index 486bd3af5a92..2fe57bc41fcb 100644
--- a/pkgs/by-name/ba/bazarr/package.nix
+++ b/pkgs/by-name/ba/bazarr/package.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.bazarr.media/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ diogotcorreia ];
     mainProgram = "bazarr";
     platforms = lib.platforms.all;
   };
