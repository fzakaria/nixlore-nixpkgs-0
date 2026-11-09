From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clickclack: add meta.changelog
Date: Mon, 09 Nov 2026 00:43:16 +0000
Message-ID: <585200.patch.e12a64316253@nixpkgs.nixlore.dev>
In-Reply-To: <585200@nixpkgs.nixlore.dev>
References: <585200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585200/commits/e12a6431625312a6f4834deb48aad0f11170c3ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickclack/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clickclack/package.nix b/pkgs/by-name/cl/clickclack/package.nix
index 489162282e77..26b23af1256e 100644
--- a/pkgs/by-name/cl/clickclack/package.nix
+++ b/pkgs/by-name/cl/clickclack/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromSourcehut {
     owner = "~proycon";
     repo = "clickclack";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-YZiGjjJU6qwfRfHKY4jCuuAonTJWA4JuwsSxRxb3C7g=";
   };
 
@@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
+    changelog = "https://git.sr.ht/~proycon/clickclack/tree/${finalAttrs.src.tag}/item/CHANGELOG.md";
     description = "Vibration/audio feedback tool to be used with virtual keyboards";
     homepage = "https://git.sr.ht/~proycon/clickclack";
     license = lib.licenses.mit;
