From: "Myzel394" <50424412+Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck-app: 1.4.5 -> 1.4.6
Date: Wed, 21 Oct 2026 07:55:02 +0000
Message-ID: <576731.patch.53692b312171@nixpkgs.nixlore.dev>
In-Reply-To: <576731@nixpkgs.nixlore.dev>
References: <576731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576731/commits/53692b312171e0186106fa8c6eb449ebed4635c5
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yuzeguitarist/Deck/compare/v1.4.5...v1.4.6

Changelog: https://github.com/yuzeguitarist/Deck/releases/tag/v1.4.6
---
 pkgs/by-name/de/deck-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
index 2fd4267197f2..e62f35e21187 100644
--- a/pkgs/by-name/de/deck-app/package.nix
+++ b/pkgs/by-name/de/deck-app/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "deck-app";
-  version = "1.4.5";
+  version = "1.4.6";
 
   src = fetchurl {
     url = "https://github.com/yuzeguitarist/Deck/releases/download/v${finalAttrs.version}/Deck.dmg";
-    hash = "sha256-U5iMoQZGycwiiehxKUB3iohvzAh42gkC1sk3AJ62Ujs=";
+    hash = "sha256-VA1MwKZVr9QRdzyzI4Sdg1b+oM1p1FDIN7f/TM2zxOc=";
   };
 
   nativeBuildInputs = [ undmg ];
