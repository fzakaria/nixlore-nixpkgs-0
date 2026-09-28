From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libavif: 1.4.1 -> 1.4.2
Date: Mon, 28 Sep 2026 17:00:09 +0000
Message-ID: <567942.patch.2b068ab68129@nixpkgs.nixlore.dev>
In-Reply-To: <567942@nixpkgs.nixlore.dev>
References: <567942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567942/commits/2b068ab681292de93e00a47b184f87b08cb60726
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Additional cherry-pick notes)

This change ends-up being required since the update to `libaom` causes a
test in `libavif` to now fail.

Upstream, which is the same upstream for both, “fixed” it in v1.4.2

 - https://github.com/AOMediaCodec/libavif/commit/74bd32ef873024213b37f19a94f30d7b155f2514

Changes: https://github.com/AOMediaCodec/libavif/releases/tag/v1.4.2
(cherry picked from commit aa0e627f6e00f52ca5ca10cf48f71f73fb2f49a9)
---
 pkgs/by-name/li/libavif/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index c778d78d66a7..8ec16503feee 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -31,7 +31,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libavif";
-  version = "1.4.1";
+  version = "1.4.2";
 
   outputs = [
     "out"
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "AOMediaCodec";
     repo = "libavif";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-035SoxHfN121mp3LGwGykReCi1WJbl2/nZH8c/VwABU=";
+    hash = "sha256-AMQ1TRPGpuBBW7tJ8xuLEVTAeOsLWTHuE0dFJjI7+W4=";
   };
 
   postPatch = ''
