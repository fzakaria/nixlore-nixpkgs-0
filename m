From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] ta-lib: 0.7.1 -> 0.8.3
Date: Thu, 09 Jul 2026 18:39:02 +0000
Message-ID: <540082.patch.24c03ed1be64@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082/commits/24c03ed1be641e47d4a09a9cdab581e5eb8730e6
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/ta-lib/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/ta-lib/package.nix b/pkgs/by-name/ta/ta-lib/package.nix
index 7250f9dcf79f..11d630add6e5 100644
--- a/pkgs/by-name/ta/ta-lib/package.nix
+++ b/pkgs/by-name/ta/ta-lib/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ta-lib";
-  version = "0.7.1";
+  version = "0.8.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,16 +16,16 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "TA-Lib";
     repo = "ta-lib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tme5YuTWdf4lCsWXF97kSeka7Vmqte0vTjwtaUNN+kA=";
+    hash = "sha256-mctOWXfnrZT7G6BJhCNVy8KwwsjEkRyohZL0rnvoFIE=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
 
   meta = {
-    description = "Add technical analysis to your own financial market trading applications";
+    description = "Technical analysis library: indicators and candlestick patterns, batch and streaming, native in C, Rust, Java, C#... and more";
     mainProgram = "ta-lib-config";
-    homepage = "https://ta-lib.org/";
-    changelog = "https://github.com/TA-Lib/ta-lib-python/blob/${finalAttrs.src.rev}/CHANGELOG";
+    homepage = "https://ta-lib.org";
+    changelog = "https://github.com/TA-Lib/ta-lib/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ rafael ];
