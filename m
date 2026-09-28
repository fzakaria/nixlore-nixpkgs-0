From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sc2-headless: adopt
Date: Mon, 28 Sep 2026 17:30:16 +0000
Message-ID: <567952.patch.bb77e848cb79@nixpkgs.nixlore.dev>
In-Reply-To: <567952@nixpkgs.nixlore.dev>
References: <567952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567952/commits/bb77e848cb7981ed5253751b11c8e7da182e3122
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc2-headless/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/sc2-headless/package.nix b/pkgs/by-name/sc/sc2-headless/package.nix
index 8b4bab9cf837..2dd8b06802dc 100644
--- a/pkgs/by-name/sc/sc2-headless/package.nix
+++ b/pkgs/by-name/sc/sc2-headless/package.nix
@@ -71,6 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://blzdistsc2-a.akamaihd.net/AI_AND_MACHINE_LEARNING_LICENSE.html";
       free = false;
     };
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
   };
 })
