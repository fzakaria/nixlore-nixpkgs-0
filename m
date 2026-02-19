From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] openspades: move NIX_CFLAGS_LINK vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 17:06:02 +0000
Message-ID: <492176.patch.87d79ab310b1@nixpkgs.nixlore.dev>
In-Reply-To: <492176@nixpkgs.nixlore.dev>
References: <492176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492176/commits/87d79ab310b1f73c74c55c833a51a28461654cc5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openspades/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openspades/package.nix b/pkgs/by-name/op/openspades/package.nix
index 4379fbe12e2c..6eebb66c8429 100644
--- a/pkgs/by-name/op/openspades/package.nix
+++ b/pkgs/by-name/op/openspades/package.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
     cp $notoFont $out/share/games/openspades/Resources/
   '';
 
-  NIX_CFLAGS_LINK = "-lopenal";
+  env.NIX_CFLAGS_LINK = "-lopenal";
 
   meta = {
     description = "Compatible client of Ace of Spades 0.75";
