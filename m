From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dragonfly-reverb: add mrtnvgr to maintainers
Date: Wed, 17 Dec 2025 16:25:54 +0000
Message-ID: <471715.patch.265f33d85d36@nixpkgs.nixlore.dev>
In-Reply-To: <471715@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715/commits/265f33d85d3683b333b225d5e261a7e5beb37c24
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dragonfly-reverb/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/dragonfly-reverb/package.nix b/pkgs/by-name/dr/dragonfly-reverb/package.nix
index 56b0cbd43762..f7874ca039fc 100644
--- a/pkgs/by-name/dr/dragonfly-reverb/package.nix
+++ b/pkgs/by-name/dr/dragonfly-reverb/package.nix
@@ -95,7 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/michaelwillis/dragonfly-reverb";
     description = "Hall-style reverb based on freeverb3 algorithms";
-    maintainers = [ lib.maintainers.magnetophon ];
+    maintainers = with lib.maintainers; [
+      magnetophon
+      mrtnvgr
+    ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     badPlatforms = [ lib.systems.inspect.patterns.isAarch ];
