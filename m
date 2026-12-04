From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] phockup: drop aanderse from maintainers
Date: Fri, 04 Dec 2026 21:39:24 +0000
Message-ID: <597674.patch.3b96e61cf646@nixpkgs.nixlore.dev>
In-Reply-To: <597674@nixpkgs.nixlore.dev>
References: <597674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597674/commits/3b96e61cf64686d6a73cb76840958fbcb24c9cab
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phockup/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ph/phockup/package.nix b/pkgs/by-name/ph/phockup/package.nix
index ed80a0727eaa..dec295077484 100644
--- a/pkgs/by-name/ph/phockup/package.nix
+++ b/pkgs/by-name/ph/phockup/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Media sorting tool to organize photos and videos from your camera in folders by year, month and day";
     homepage = "https://github.com/ivandokov/phockup";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ aanderse ];
+    maintainers = [ ];
     mainProgram = "phockup";
   };
 })
