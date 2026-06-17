From: "TheCodedKid" <samuel.raumin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.atopile: add thecodedkid to maintainers
Date: Wed, 17 Jun 2026 22:51:51 +0000
Message-ID: <532805.patch.6a36092bdd14@nixpkgs.nixlore.dev>
In-Reply-To: <532805@nixpkgs.nixlore.dev>
References: <532805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805/commits/6a36092bdd14611c80e1d778d0574652f335c834
X-GitHub-Login: TheCodedKid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atopile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index cbac1fd6c0f7..62cc18a5698d 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -239,7 +239,7 @@ buildPythonPackage (finalAttrs: {
     downloadPage = "https://github.com/atopile/atopile";
     changelog = "https://github.com/atopile/atopile/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ thecodedkid ];
     mainProgram = "ato";
   };
 })
