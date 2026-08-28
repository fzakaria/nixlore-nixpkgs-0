From: "Dmitry Skibitsky" <dmitryskibitsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-terminal: 0.2026.09.09.08.26.stable_02 -> 0.2026.09.16.08.27.stable_02
Date: Fri, 28 Aug 2026 18:52:53 +0000
Message-ID: <557470.patch.f6837689f667@nixpkgs.nixlore.dev>
In-Reply-To: <557470@nixpkgs.nixlore.dev>
References: <557470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557470/commits/f6837689f66786e0b8a3f11e2edf73b605c5ee64
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also update license: Warp open-sourced its terminal client under a
dual MIT/AGPL-3.0-only license on 2026-04-28 (see warpdotdev/warp's
Cargo.toml and LICENSE-MIT/LICENSE-AGPL).

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/wa/warp-terminal/package.nix   |  5 ++++-
 pkgs/by-name/wa/warp-terminal/versions.json | 13 +++++++------
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index dfcfe9450d30..1ed9dea733b3 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -128,7 +128,10 @@ let
   meta = {
     description = "Rust-based terminal";
     homepage = "https://www.warp.dev";
-    license = lib.licenses.unfree;
+    license = with lib.licenses; [
+      mit
+      agpl3Only
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
       _4evy
diff --git a/pkgs/by-name/wa/warp-terminal/versions.json b/pkgs/by-name/wa/warp-terminal/versions.json
index 82d72a23e748..a12c6a1bc6ff 100644
--- a/pkgs/by-name/wa/warp-terminal/versions.json
+++ b/pkgs/by-name/wa/warp-terminal/versions.json
@@ -1,14 +1,15 @@
 {
   "darwin": {
-    "hash": "sha256-1VkabqdyHIeffNVk/2iehifmjtfrZ6fgLY2CJr2D39M=",
-    "version": "0.2026.09.09.08.26.stable_02"
+    "hash": "sha256-gm7isaUQOhdMuL5ER9G3Q55Q85AadOT3SMgz5WelhrE=",
+    "version": "0.2026.09.16.08.27.stable_02"
   },
   "linux_x86_64": {
-    "hash": "sha256-Z+Sy2biI1Ezdb2A9xrKYRfUZxtrvqk/brrONhyvPOfc=",
-    "version": "0.2026.09.09.08.26.stable_02"
+    "hash": "sha256-Q67uVy1EfmCwPIzLER5KfWVL8XNKyNirN5MMfeq90NQ=",
+    "version": "0.2026.09.16.08.27.stable_02"
   },
   "linux_aarch64": {
-    "hash": "sha256-wWLlkJctUR0yFe5NcjkTdTTzppoP1ECip3185/T0gCE=",
-    "version": "0.2026.09.09.08.26.stable_02"
+    "hash": "sha256-mCehwcfJl0sXUKZy/D9wKbkBHPt1s/nycKCJGlBNLgg=",
+    "version": "0.2026.09.16.08.27.stable_02"
   }
 }
+
