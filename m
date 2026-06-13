From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sc3-plugins: add pretentiousUsername as maintainer
Date: Sat, 13 Jun 2026 22:23:18 +0000
Message-ID: <531489.patch.9e0033270b09@nixpkgs.nixlore.dev>
In-Reply-To: <531489@nixpkgs.nixlore.dev>
References: <531489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531489/commits/9e0033270b0905f4905a6a24699008e2756332f7
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/supercollider/plugins/sc3-plugins.nix        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
index f13f8feb1c17..6377ada48dca 100644
--- a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
+++ b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
@@ -48,7 +48,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Community plugins for SuperCollider";
     homepage = "https://supercollider.github.io/sc3-plugins/";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      pretentiousUsername
+    ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
   };
