From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avogadrolibs: fix license
Date: Thu, 17 Sep 2026 12:32:02 +0000
Message-ID: <564198.patch.37cad81bc43c@nixpkgs.nixlore.dev>
In-Reply-To: <564198@nixpkgs.nixlore.dev>
References: <564198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564198/commits/37cad81bc43c683f2667ee66d42c432701d1867a
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/av/avogadrolibs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/av/avogadrolibs/package.nix b/pkgs/by-name/av/avogadrolibs/package.nix
index 7c1265177be2..0e7114851fe5 100644
--- a/pkgs/by-name/av/avogadrolibs/package.nix
+++ b/pkgs/by-name/av/avogadrolibs/package.nix
@@ -96,6 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ sheepforce ];
     homepage = "https://github.com/OpenChemistry/avogadrolibs";
     platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.bsd3;
   };
 })
