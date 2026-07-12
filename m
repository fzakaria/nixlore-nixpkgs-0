From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddhx: 0.10.0 -> 0.11.0
Date: Sun, 12 Jul 2026 23:00:03 +0000
Message-ID: <541240.patch.eb062080d047@nixpkgs.nixlore.dev>
In-Reply-To: <541240@nixpkgs.nixlore.dev>
References: <541240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541240/commits/eb062080d04766dd3e2cf5dbb418018b9b47a7c4
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dd86k/ddhx/releases/tag/v0.11.0
Diff: https://github.com/dd86k/ddhx/compare/v0.10.0...v0.11.0
---
 pkgs/by-name/dd/ddhx/dub-lock.json | 3 ---
 pkgs/by-name/dd/ddhx/package.nix   | 6 +++---
 2 files changed, 3 insertions(+), 6 deletions(-)
 delete mode 100644 pkgs/by-name/dd/ddhx/dub-lock.json

diff --git a/pkgs/by-name/dd/ddhx/dub-lock.json b/pkgs/by-name/dd/ddhx/dub-lock.json
deleted file mode 100644
index 18a1e415e562..000000000000
--- a/pkgs/by-name/dd/ddhx/dub-lock.json
+++ /dev/null
@@ -1,3 +0,0 @@
-{
-  "dependencies": {}
-}
diff --git a/pkgs/by-name/dd/ddhx/package.nix b/pkgs/by-name/dd/ddhx/package.nix
index 033080c49167..cc4b9676cd56 100644
--- a/pkgs/by-name/dd/ddhx/package.nix
+++ b/pkgs/by-name/dd/ddhx/package.nix
@@ -5,16 +5,16 @@
 }:
 buildDubPackage (finalAttrs: {
   pname = "ddhx";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "dd86k";
     repo = "ddhx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1dbY7xUOpwihrppuB+tyHuV2b12E4Yv2J69LXULxmg0=";
+    hash = "sha256-mK9vGPeHjKyElXrLmGCdon3PIYpQB2VzhgvKouk/kpA=";
   };
 
-  dubLock = ./dub-lock.json;
+  dubLock.dependencies = { };
 
   installPhase = ''
     runHook preInstall
