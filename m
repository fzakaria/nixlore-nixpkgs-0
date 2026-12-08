From: "Myzel394" <50424412+Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck-app: 1.4.6 -> 1.4.7
Date: Tue, 08 Dec 2026 13:57:51 +0000
Message-ID: <599269.patch.f7f410a38ded@nixpkgs.nixlore.dev>
In-Reply-To: <599269@nixpkgs.nixlore.dev>
References: <599269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599269/commits/f7f410a38ded4c5a991dcfacad921c25d68346dd
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yuzeguitarist/Deck/compare/v1.4.6...v1.4.7

Changelog: https://github.com/yuzeguitarist/Deck/releases/tag/v1.4.7
---
 pkgs/by-name/de/deck-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deck-app/package.nix b/pkgs/by-name/de/deck-app/package.nix
index e62f35e21187..7f74361a0094 100644
--- a/pkgs/by-name/de/deck-app/package.nix
+++ b/pkgs/by-name/de/deck-app/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "deck-app";
-  version = "1.4.6";
+  version = "1.4.7";
 
   src = fetchurl {
     url = "https://github.com/yuzeguitarist/Deck/releases/download/v${finalAttrs.version}/Deck.dmg";
-    hash = "sha256-VA1MwKZVr9QRdzyzI4Sdg1b+oM1p1FDIN7f/TM2zxOc=";
+    hash = "sha256-qG7ZwRd/oka6jW4py5gvMUS3cFAZBO/Hi7l6wccwYls=";
   };
 
   nativeBuildInputs = [ undmg ];
