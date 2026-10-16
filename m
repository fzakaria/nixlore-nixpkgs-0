From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: 26.1007.71326 -> 26.1013.31256
Date: Fri, 16 Oct 2026 12:33:30 +0000
Message-ID: <574824.patch.031b72b6c45c@nixpkgs.nixlore.dev>
In-Reply-To: <574824@nixpkgs.nixlore.dev>
References: <574824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574824/commits/031b72b6c45cf345c49a3170401ce725e3c1e49d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/ch/chatgpt/package.nix |  2 ++
 pkgs/by-name/ch/chatgpt/source.json | 18 +++++++++---------
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index d946b8aab0b8..c58058d6324e 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -46,6 +46,7 @@
   pango,
   qt6,
   systemdLibs,
+  tpm2-tss,
 
   # runtime deps
   bubblewrap,
@@ -140,6 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     stdenv.cc.cc.lib
     systemdLibs
+    tpm2-tss
   ];
 
   runtimeDependencies = lib.optionals isLinux [
diff --git a/pkgs/by-name/ch/chatgpt/source.json b/pkgs/by-name/ch/chatgpt/source.json
index 159aa06fb343..78e0183e39c2 100644
--- a/pkgs/by-name/ch/chatgpt/source.json
+++ b/pkgs/by-name/ch/chatgpt/source.json
@@ -1,23 +1,23 @@
 {
   "aarch64-darwin": {
-    "version": "26.1007.71326",
+    "version": "26.1013.31256",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1007.71326.zip",
-      "hash": "sha256-igaIm9tafy4IBj+dZd1D0GwiPZteFfoSzcdq1fB9qXM="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/ChatGPT-darwin-arm64-26.1013.31256.zip",
+      "hash": "sha256-XHXeIRmaJjei8fZICGzxEFVl7sromsDljPFRobFscDw="
     }
   },
   "aarch64-linux": {
-    "version": "26.1007.71326",
+    "version": "26.1013.31256",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1007.71326_arm64.deb",
-      "hash": "sha256-2fvYVKFSLtsrU8dVo+pez6Z7P4wDUxNAW1CWckLvugo="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1013.31256_arm64.deb",
+      "hash": "sha256-FynaC5Vc5fvXq+ToaX8/pYvpVDEByRGMR67UJVm4o5Y="
     }
   },
   "x86_64-linux": {
-    "version": "26.1007.71326",
+    "version": "26.1013.31256",
     "src": {
-      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1007.71326_amd64.deb",
-      "hash": "sha256-DgBrSTFxL1qQ1M0ElyxuC1M87c39srUZRtW5NnRx9VY="
+      "url": "https://persistent.oaistatic.com/codex-app-prod/linux/deb/pool/main/c/chatgpt/chatgpt_26.1013.31256_amd64.deb",
+      "hash": "sha256-cMzyub94CY57u/3b8e4Zao/dQr63538W3UL6ujZAMyQ="
     }
   }
 }
