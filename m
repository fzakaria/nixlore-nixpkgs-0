From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] radiotray-ng: adopt as maintainer
Date: Sat, 03 Jan 2026 04:59:35 +0000
Message-ID: <476505.patch.957dad692a9a@nixpkgs.nixlore.dev>
In-Reply-To: <476505@nixpkgs.nixlore.dev>
References: <476505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476505/commits/957dad692a9a88fa83ccbe941fafbd68e8af50e7
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radiotray-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/radiotray-ng/package.nix b/pkgs/by-name/ra/radiotray-ng/package.nix
index a41aa5ef4906..f844a04d46c3 100644
--- a/pkgs/by-name/ra/radiotray-ng/package.nix
+++ b/pkgs/by-name/ra/radiotray-ng/package.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Internet radio player for linux";
     homepage = "https://github.com/ebruck/radiotray-ng";
     license = lib.licenses.gpl3;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.somasis ];
     platforms = lib.platforms.linux;
   };
 })
