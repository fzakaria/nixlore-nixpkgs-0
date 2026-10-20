From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] et: add lennartmueh as maintainer
Date: Tue, 20 Oct 2026 15:13:55 +0000
Message-ID: <576441.patch.ad72e4e57386@nixpkgs.nixlore.dev>
In-Reply-To: <576441@nixpkgs.nixlore.dev>
References: <576441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576441/commits/ad72e4e573866e745ec710c564ae88529a500db6
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/et/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/et/package.nix b/pkgs/by-name/et/et/package.nix
index 0680d3bb213e..e4e30fbe5749 100644
--- a/pkgs/by-name/et/et/package.nix
+++ b/pkgs/by-name/et/et/package.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/oxzi/et";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ lennartmueh ];
   };
 })
