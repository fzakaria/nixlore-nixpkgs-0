From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] matrix-continuwuity_latest: 26.7.2 -> 26.7.3
Date: Mon, 28 Sep 2026 08:07:44 +0000
Message-ID: <567772.patch.b03ac3a988b8@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772/commits/b03ac3a988b858d082a7db27529d298a650ddb78
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://forgejo.ellis.link/continuwuation/continuwuity/releases/tag/v26.7.3
Changelog: https://forgejo.ellis.link/continuwuation/continuwuity/src/commit/v26.7.3/CHANGELOG.md
Diff: https://forgejo.ellis.link/continuwuation/continuwuity/compare/v26.7.2...v26.7.3

Fixes: GHSA-v2x6-m99h-vqxx
(cherry picked from commit d578214c2746c7830918777a16d45074795ac37a)
---
 pkgs/by-name/ma/matrix-continuwuity_latest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
index 88f63a254e87..1f16b3fdc466 100644
--- a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
@@ -17,17 +17,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-continuwuity";
-  version = "26.7.2";
+  version = "26.7.3";
 
   src = fetchFromGitea {
     domain = "forgejo.ellis.link";
     owner = "continuwuation";
     repo = "continuwuity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uE38tYYgze2q4hgW1mzk5CLTD3ezAwCnj+RQOmZtCdw=";
+    hash = "sha256-Uj4fcHoTiQ/G5vyEnSOatjdqaUquGSlOxeTt32F2xew=";
   };
 
-  cargoHash = "sha256-DZsRr0Xt/7HnlNCZfXK4dUILK/uEOnSD+r26OxvycD0=";
+  cargoHash = "sha256-6C4dXm9+m2sKA4m1YXocifX4ss61s6/L2FeXzfkowMs=";
 
   nativeBuildInputs = [
     pkg-config
