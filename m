From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worldpainter: move icon to spec-compliant location
Date: Tue, 17 Feb 2026 04:33:06 +0000
Message-ID: <491278.patch.1e0373ac3a32@nixpkgs.nixlore.dev>
In-Reply-To: <491278@nixpkgs.nixlore.dev>
References: <491278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491278/commits/1e0373ac3a326494e256890a7bcee396c01a6791
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worldpainter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/worldpainter/package.nix b/pkgs/by-name/wo/worldpainter/package.nix
index b98a5d77fe4e..5203e791de79 100644
--- a/pkgs/by-name/wo/worldpainter/package.nix
+++ b/pkgs/by-name/wo/worldpainter/package.nix
@@ -37,8 +37,8 @@ stdenv.mkDerivation rec {
     find .install4j/ -maxdepth 1 -type f -exec install -Dm644 {} "$out/.install4j/" \;
     find .install4j/user/ -maxdepth 1 -type f -exec install -Dm644 {} "$out/.install4j/user/" \;
 
-    mkdir -p $out/share/{pixmaps,applications}
-    install -Dm644 .install4j/i4j_extf_8_jed6s0_1y6kkxa.png   "$out/share/pixmaps/worldpainter.png"
+    mkdir -p $out/share/applications
+    install -Dm644 .install4j/i4j_extf_8_jed6s0_1y6kkxa.png   "$out/share/icons/hicolor/128x128/apps/worldpainter.png"
     runHook postInstall
   '';
 
